<?php

namespace App\Controllers\Api;

use CodeIgniter\RESTful\ResourceController;
use Config\Database;

class Reports extends ResourceController
{
    protected $format = 'json';

    public function index()
    {
        $db = Database::connect();
        
        // Tangkap parameter filter tanggal dari React
        $startDate = $this->request->getGet('start_date');
        $endDate   = $this->request->getGet('end_date');

        // Query ke tabel transactions (Tarik juga nama kasir & pelanggan)
        $builder = $db->table('transactions t')
                      ->select('t.*, u.name as cashier_name, c.name as customer_name')
                      ->join('users u', 'u.id = t.user_id', 'left')
                      ->join('customers c', 'c.id = t.customer_id', 'left')
                      ->orderBy('t.id', 'DESC'); // Yang terbaru di atas

        // Kalau ada filter tanggal, aplikasikan ke Query
        if (!empty($startDate) && !empty($endDate)) {
            $builder->where('DATE(t.created_at) >=', $startDate);
            $builder->where('DATE(t.created_at) <=', $endDate);
        }

        $transactions = $builder->get()->getResult();

        // Hitung Summary Cuan Otomatis
        $totalRevenue = 0;
        $totalDiscount = 0;
        
        foreach ($transactions as $trx) {
            $totalRevenue += $trx->grand_total;
            $totalDiscount += $trx->discount;
        }

        return $this->respond([
            'status'  => 200,
            'message' => 'Laporan Penjualan Berhasil Diambil',
            'data'    => [
                'transactions' => $transactions,
                'summary'      => [
                    'total_revenue'      => $totalRevenue,
                    'total_transactions' => count($transactions),
                    'total_discount'     => $totalDiscount
                ]
            ]
        ]);
    }
}
