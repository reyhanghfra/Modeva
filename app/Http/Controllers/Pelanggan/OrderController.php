<?php

namespace App\Http\Controllers\Pelanggan;

use App\Http\Controllers\Controller;
use App\Models\Order;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\View\View;

class OrderController extends Controller
{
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