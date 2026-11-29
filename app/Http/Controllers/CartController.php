<?php

namespace App\Http\Controllers;

use App\Models\ProductVariant;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class CartController extends Controller
{
    public function index(Request $request): View
    {
        $cart = $request->session()->get('cart', []);

        // Buang item yang sudah tidak tersedia dan sesuaikan jumlah dengan stok terbaru
        $lines = ProductVariant::with('product')->whereIn('id', array_keys($cart))->get()
            ->filter(fn ($v) => $v->product->is_active && $v->stock > 0)
            ->map(fn ($v) => ['variant' => $v, 'quantity' => min($cart[$v->id], $v->stock)]);

        $request->session()->put('cart', $lines->mapWithKeys(fn ($l) => [$l['variant']->id => $l['quantity']])->all());

        $subtotal = $lines->sum(fn ($l) => (int) $l['variant']->product->price * $l['quantity']);

        return view('cart.index', compact('lines', 'subtotal'));
    }

    public function store(Request $request): RedirectResponse
    {
        $data = $request->validate([
            'variant_id' => ['required', 'integer', 'exists:product_variants,id'],
            'quantity' => ['required', 'integer', 'min:1', 'max:99'],
        ]);

        $variant = ProductVariant::with('product')->findOrFail($data['variant_id']);
        abort_unless($variant->product->is_active, 404);

        if ($variant->stock < 1) {
            return back()->withErrors(['quantity' => 'Stok varian ini habis.']);
        }

        $cart = $request->session()->get('cart', []);
        $cart[$variant->id] = min(($cart[$variant->id] ?? 0) + $data['quantity'], $variant->stock);
        $request->session()->put('cart', $cart);

        return redirect()->route('cart.index')->with('success', 'Produk ditambahkan ke keranjang.');
    }

    public function update(Request $request, ProductVariant $variant): RedirectResponse
    {
        $data = $request->validate(['quantity' => ['required', 'integer', 'min:1']]);
        $cart = $request->session()->get('cart', []);

        if (isset($cart[$variant->id])) {
            $cart[$variant->id] = min($data['quantity'], max($variant->stock, 1));
            $request->session()->put('cart', $cart);
        }

        return redirect()->route('cart.index');
    }

    public function destroy(Request $request, ProductVariant $variant): RedirectResponse
    {
        $request->session()->forget('cart.' . $variant->id);

        return redirect()->route('cart.index');
    }
}