<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Laporan Penjualan Modeva</title>
    <style>
        @page { margin: 2cm; }
        body { font-family: "Times New Roman", Times, serif; font-size: 11pt; color: #000000; }
        h1 { font-size: 14pt; text-align: center; margin: 0 0 4px 0; }
        h2 { font-size: 12pt; margin: 18px 0 6px 0; }
        .periode { text-align: center; margin-bottom: 14px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #000000; padding: 4px 6px; text-align: left; }
        th { font-weight: bold; }
        .num { text-align: right; }
        .footer { margin-top: 18px; font-size: 9pt; }
    </style>
</head>
<body>
    <h1>LAPORAN PENJUALAN MODEVA</h1>
    <div class="periode">
        Periode: {{ $start->translatedFormat('d F Y') }} s/d {{ $end->translatedFormat('d F Y') }}
        ({{ $isFiltered ? 'Filter Kustom' : 'Bulan Berjalan' }})<br>
        Status pesanan: Selesai
    </div>

    <h2>Ringkasan Penjualan</h2>
    <table>
        <tr>
            <th style="width: 60%;">Keterangan</th>
            <th class="num">Nilai</th>
        </tr>
        <tr>
            <td>Total Penjualan</td>
            <td class="num">{{ $summary['total_penjualan_formatted'] }}</td>
        </tr>
        <tr>
            <td>Transaksi Selesai</td>
            <td class="num">{{ $summary['jumlah_transaksi'] }}</td>
        </tr>
        <tr>
            <td>Total Unit Terjual</td>
            <td class="num">{{ $summary['total_unit_terjual'] }}</td>
        </tr>
        <tr>
            <td>Rata-rata per Pesanan</td>
            <td class="num">{{ $summary['rata_rata_pesanan_formatted'] }}</td>
        </tr>
        <tr>
            <td>Estimasi Laba (margin {{ $summary['margin_persen'] }}%, HPP belum tersedia)</td>
            <td class="num">{{ $summary['estimasi_laba_formatted'] }}</td>
        </tr>
    </table>

    <h2>Produk Terlaris</h2>
    <table>
        <tr>
            <th style="width: 10%;">No</th>
            <th>Nama Produk</th>
            <th class="num">Qty Terjual</th>
            <th class="num">Pendapatan</th>
        </tr>
        @forelse ($topProducts as $product)
            <tr>
                <td>{{ $product['rank'] }}</td>
                <td>{{ $product['product_name'] }}</td>
                <td class="num">{{ $product['qty_terjual'] }}</td>
                <td class="num">{{ $product['pendapatan_formatted'] }}</td>
            </tr>
        @empty
            <tr>
                <td colspan="4">Tidak ada produk terjual pada periode ini.</td>
            </tr>
        @endforelse
    </table>

    <h2>Rincian Transaksi Selesai</h2>
    <table>
        <tr>
            <th>Nomor Pesanan</th>
            <th>Tanggal</th>
            <th>Pelanggan</th>
            <th class="num">Total</th>
        </tr>
        @forelse ($orders as $order)
            <tr>
                <td>{{ $order->order_number }}</td>
                <td>{{ $order->created_at?->format('Y-m-d H:i') }}</td>
                <td>{{ $order->user?->name ?? '-' }}</td>
                <td class="num">{{ \App\Support\Rupiah::format((int) $order->total) }}</td>
            </tr>
        @empty
            <tr>
                <td colspan="4">Tidak ada transaksi selesai pada periode ini.</td>
            </tr>
        @endforelse
    </table>

    <div class="footer">Dicetak pada {{ now()->translatedFormat('d F Y H:i') }}</div>
</body>
</html>