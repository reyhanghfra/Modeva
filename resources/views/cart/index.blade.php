@extends('layouts.customer')

@section('title', 'Keranjang Belanja - MODEVA')

@section('content')
@php
    $checkout = Route::has('checkout.index') ? route('checkout.index') : '#';
@endphp

<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10 sm:py-14">
    <h1 class="font-serif text-5xl sm:text-6xl font-medium text-[#1C1917]">Keranjang Belanja</h1>

    @if (session('success'))
        <div class="mt-6 rounded-2xl bg-emerald-50 border border-emerald-200/60 px-5 py-3 text-sm text-emerald-800">{{ session('success') }}</div>
    @endif
    @if ($errors->any())
        <div class="mt-6 rounded-2xl bg-rose-50 border border-rose-200/60 px-5 py-3 text-sm text-rose-800">{{ $errors->first() }}</div>
    @endif

    @if ($lines->isEmpty())
        <div class="mt-10 bg-white rounded-3xl border border-[#EFECE6] p-12 text-center text-[#78716C]">
            <p>Keranjang Anda masih kosong.</p>
            <a href="{{ route('products.index') }}" class="inline-block mt-5 px-7 py-3 rounded-full bg-[#222222] text-white text-sm font-medium hover:bg-black transition-colors">Mulai Belanja</a>
        </div>
    @else
        <div class="mt-10 grid gap-8 lg:grid-cols-3 items-start">
            <div class="lg:col-span-2 space-y-4">
                @foreach ($lines as $line)
                    @php
                        $v = $line['variant'];
                        $p = $v->product;
                        $qty = $line['quantity'];
                        $src = $p->image && \Illuminate\Support\Facades\Storage::disk('public')->exists($p->image)
                            ? \Illuminate\Support\Facades\Storage::url($p->image)
                            : null;
                    @endphp
                    <div class="bg-white rounded-3xl border border-[#EFECE6] p-5 flex gap-5">
                        <a href="{{ route('products.show', $p->slug) }}" class="w-24 h-36 sm:w-28 sm:h-40 shrink-0 rounded-xl overflow-hidden bg-[#EDE7DF]">
                            @if ($src)
                                <img src="{{ $src }}" alt="{{ $p->name }}" class="h-full w-full object-cover">
                            @endif
                        </a>

                        <div class="flex-1 min-w-0 flex flex-col">
                            <div class="flex items-start justify-between gap-3">
                                <div class="min-w-0">
                                    <p class="text-[11px] uppercase tracking-[0.2em] text-[#78716C]">{{ $p->brand }}</p>
                                    <a href="{{ route('products.show', $p->slug) }}" class="mt-1 block text-[#1C1917]">{{ $p->name }}</a>
                                    <p class="mt-2 text-sm text-[#78716C]">{{ $v->color }} · {{ $v->size }}</p>
                                </div>
                                <form method="POST" action="{{ route('cart.destroy', $v) }}">
                                    @csrf
                                    @method('DELETE')
                                    <button type="submit" aria-label="Hapus dari keranjang" class="p-2 text-[#A8A29E] hover:text-rose-700 transition-colors">
                                        <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18M8 6V4h8v2m-9 0 1 14h8l1-14M10 11v6M14 11v6"/></svg>
                                    </button>
                                </form>
                            </div>

                            <div class="mt-auto pt-4 flex items-center justify-between gap-3">
                                <form method="POST" action="{{ route('cart.update', $v) }}" class="inline-flex items-center rounded-full border border-[#D9D0C5]">
                                    @csrf
                                    @method('PATCH')
                                    <button type="submit" name="quantity" value="{{ $qty - 1 }}" @disabled($qty <= 1) aria-label="Kurangi jumlah" class="h-11 w-11 flex items-center justify-center rounded-full hover:bg-[#F2EFE9] disabled:opacity-40 disabled:hover:bg-transparent">
                                        <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75" stroke-linecap="round"><path d="M5 12h14"/></svg>
                                    </button>
                                    <span class="w-8 text-center text-sm">{{ $qty }}</span>
                                    <button type="submit" name="quantity" value="{{ $qty + 1 }}" @disabled($qty >= $v->stock) aria-label="Tambah jumlah" class="h-11 w-11 flex items-center justify-center rounded-full hover:bg-[#F2EFE9] disabled:opacity-40 disabled:hover:bg-transparent">
                                        <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75" stroke-linecap="round"><path d="M12 5v14M5 12h14"/></svg>
                                    </button>
                                </form>
                                <p class="font-semibold text-[#1C1917]">{{ \App\Support\Rupiah::format((int) $p->price * $qty) }}</p>
                            </div>
                        </div>
                    </div>
                @endforeach
            </div>

            <div class="bg-white rounded-3xl border border-[#EFECE6] p-6 sm:p-7 lg:sticky lg:top-28">
                <h2 class="font-serif text-2xl text-[#1C1917]">Ringkasan Pesanan</h2>
                <dl class="mt-6 space-y-3 text-sm">
                    <div class="flex justify-between">
                        <dt class="text-[#78716C]">Subtotal</dt>
                        <dd>{{ \App\Support\Rupiah::format($subtotal) }}</dd>
                    </div>
                    <div class="flex justify-between">
                        <dt class="text-[#78716C]">Ongkos kirim</dt>
                        <dd>Dihitung saat checkout</dd>
                    </div>
                    <div class="flex justify-between pt-4 border-t border-[#EFECE6] text-base font-semibold">
                        <dt>Total</dt>
                        <dd>{{ \App\Support\Rupiah::format($subtotal) }}</dd>
                    </div>
                </dl>
                <a href="{{ $checkout }}" class="mt-6 block text-center rounded-full bg-[#222222] text-white text-sm font-medium py-3.5 hover:bg-black transition-colors">Lanjut ke Checkout</a>
            </div>
        </div>
    @endif
</div>
@endsection