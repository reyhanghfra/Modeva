<?php

namespace App\Http\Controllers\Pelanggan;

use App\Models\Shipment;
use Illuminate\Http\RedirectResponse;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;
use App\Http\Controllers\Controller;
use App\Models\Order;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\View\View;

class OrderController extends Controller
{
    public function complete(Request $request, Order $order): RedirectResponse
{
    // Binding {order} untuk route ini tidak membatasi pemilik, jadi cek manual
    abort_unless($order->user_id === $request->user()->id, 404);

    DB::transaction(function () use ($order) {
        $locked = Order::whereKey($order->id)->lockForUpdate()->firstOrFail();
        $shipment = Shipment::where('order_id', $locked->id)->first();

        if ($locked->status !== Order::STATUS_DIKIRIM || ! $shipment) {
            throw ValidationException::withMessages([
                'status' => 'Pesanan belum berstatus dikirim.',
            ]);
        }

        $shipment->update(['delivered_at' => now()]);
        $locked->update(['status' => Order::STATUS_SELESAI]);
    });

    return redirect()
        ->route('pelanggan.orders.history', ['order' => $order->order_number])
        ->with('success', 'Terima kasih! Pesanan telah dikonfirmasi diterima.');
}

    public function index(Request $request): View
    {
        $userId = $request->user()->id;
        $orders = Order::where('user_id', $userId)->latest('id')->take(10)->pluck('order_number');
        $number = $request->string('order')->toString() ?: $orders->first();

        // Dibatasi ke pesanan milik user login: pesanan orang lain => 404
        $order = $number
            ? Order::with(['items', 'latestPayment', 'shipment', 'user.customer'])
                ->where('user_id', $userId)
                ->where('order_number', $number)
                ->firstOrFail()
            : null;

        $images = $order
            ? Product::whereIn('id', $order->items->pluck('product_id')->filter())->pluck('image', 'id')
            : collect();

        return view('pelanggan.pesanan.index', compact('orders', 'order', 'images'));
    }
}