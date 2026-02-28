<?php

namespace App\Controllers\Api;

use CodeIgniter\RESTful\ResourceController;
use Config\Database;

class MonthlyCash extends ResourceController
{
    public function index()
    {
        $db = Database::connect();
        
        // Tangkap parameter bulan & tahun (Default: bulan ini)
        $month = $this->request->getGet('month') ?? date('m');
        $year  = $this->request->getGet('year') ?? date('Y');

        // 1. Hitung Summary (Total Sebulan)
        $salesQuery = $db->query("SELECT SUM(grand_total) as total FROM transactions WHERE MONTH(created_at) = ? AND YEAR(created_at) = ?", [$month, $year])->getRow();
        $inQuery    = $db->query("SELECT SUM(amount) as total FROM cash_mutations WHERE type = 'in' AND MONTH(created_at) = ? AND YEAR(created_at) = ?", [$month, $year])->getRow();
        $outQuery   = $db->query("SELECT SUM(amount) as total FROM cash_mutations WHERE type = 'out' AND MONTH(created_at) = ? AND YEAR(created_at) = ?", [$month, $year])->getRow();

        $sales   = $salesQuery->total ?? 0;
        $cashIn  = $inQuery->total ?? 0;
        $cashOut = $outQuery->total ?? 0;
        $netBalance = $sales + $cashIn - $cashOut;

        // 2. Breakdown Data Harian (Untuk Grafik)
        $daysInMonth = date('t', strtotime("$year-$month-01"));
        $dailyData = [];

        for ($i = 1; $i <= $daysInMonth; $i++) {
            $dateStr = sprintf("%04d-%02d-%02d", $year, $month, $i);

            $dSales = $db->query("SELECT SUM(grand_total) as total FROM transactions WHERE DATE(created_at) = ?", [$dateStr])->getRow()->total ?? 0;
            $dIn    = $db->query("SELECT SUM(amount) as total FROM cash_mutations WHERE type = 'in' AND DATE(created_at) = ?", [$dateStr])->getRow()->total ?? 0;
            $dOut   = $db->query("SELECT SUM(amount) as total FROM cash_mutations WHERE type = 'out' AND DATE(created_at) = ?", [$dateStr])->getRow()->total ?? 0;

            $dailyData[] = [
                'date'     => $i,
                'sales'    => (float)$dSales,
                'cash_in'  => (float)$dIn,
                'cash_out' => (float)$dOut,
                'net'      => (float)($dSales + $dIn - $dOut)
            ];
        }

        return $this->respond([
            'status' => 200,
            'data'   => [
                'summary' => [
                    'sales'       => (float)$sales,
                    'cash_in'     => (float)$cashIn,
                    'cash_out'    => (float)$cashOut,
                    'net_balance' => (float)$netBalance
                ],
                'daily' => $dailyData
            ]
        ]);
    }
}
