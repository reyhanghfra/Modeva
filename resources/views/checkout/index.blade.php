@extends('layouts.customer')

@section('title', 'Checkout - MODEVA')

@section('content')
@php
    $input = 'mt-2 w-full rounded-xl border border-[#D9D0C5] bg-white px-4 py-3 text-sm text-[#1C1917] placeholder:text-[#A8A29E] focus:border-[#78716C] focus:outline-none focus:ring-1 focus:ring-[#78716C]';
    $selected = old('courier', array_key_first($couriers));
@endphp

<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10 sm:py-14">
    <h1 class="font-serif text-5xl sm:text-6xl font-medium text-[#1C1917]">Checkout</h1>

    @if ($errors->has('cart'))
        <div class="mt-6 rounded-2xl bg-rose-50 border border-rose-200/60 px-5 py-3 text-sm text-rose-800">{{ $errors->first('cart') }}</div>
    @endif

    <form id="checkout-form" method="POST" action="{{ route('checkout.store') }}" class="mt-10 grid gap-8 lg:grid-cols-3 items-start">
        @csrf

        <div class="lg:col-span-2 space-y-6">
            {{-- Data Pengiriman --}}
            <section class="bg-white rounded-3xl border border-[#EFECE6] p-6 sm:p-7">
                <h2 class="font-serif text-2xl text-[#1C1917]">Data Pengiriman</h2>
                <div class="mt-5 space-y-5">
                    <label class="block">
                        <span class="text-xs text-[#57534E]">Nama Lengkap</span>
                        <input type="text" name="name" value="{{ old('name', $user->name) }}" placeholder="Contoh: Anindya Putri" required class="{{ $input }}">
                        @error('name')<span class="mt-1 block text-xs text-rose-700">{{ $message }}</span>@enderror
                    </label>
                    <label class="block">
                        <span class="text-xs text-[#57534E]">Nomor WhatsApp</span>
                        <input type="text" name="phone" value="{{ old('phone', $user->customer?->phone) }}" placeholder="0812-3456-7890" required class="{{ $input }}">
                        @error('phone')<span class="mt-1 block text-xs text-rose-700">{{ $message }}</span>@enderror
                    </label>
                    <label class="block">
                        <span class="text-xs text-[#57534E]">Alamat Pengiriman</span>
                        <textarea name="address" rows="4" placeholder="Nama jalan, nomor, kelurahan, kecamatan, kota, kode pos" required class="{{ $input }}">{{ old('address', $user->customer?->address) }}</textarea>
                        @error('address')<span class="mt-1 block text-xs text-rose-700">{{ $message }}</span>@enderror
                    </label>
                </div>
            </section>

            {{-- Kurir Pengiriman --}}
            <section class="bg-white rounded-3xl border border-[#EFECE6] p-6 sm:p-7">
                <h2 class="font-serif text-2xl text-[#1C1917]">Kurir Pengiriman</h2>
                <div class="mt-5 space-y-3">
                    @foreach ($couriers as $key => $c)
                        <label class="flex items-center gap-4 rounded-2xl border border-[#E7E0D7] px-5 py-4 cursor-pointer transition-colors has-[:checked]:border-[#1C1917] has-[:checked]:bg-[#FAF8F5]">
                            <input type="radio" name="courier" value="{{ $key }}" data-fee="{{ $c['fee'] }}" @checked($selected === $key) class="h-4 w-4 accent-[#1C1917]">
                            <span class="flex-1">
                                <span class="block text-sm text-[#1C1917]">{{ $c['name'] }}</span>
                                <span class="block text-xs text-[#78716C]">{{ $c['eta'] }}</span>
                            </span>
                            <span class="text-sm font-semibold text-[#1C1917]">{{ \App\Support\Rupiah::format($c['fee']) }}</span>
                        </label>
                    @endforeach
                </div>
                @error('courier')<p class="mt-3 text-xs text-rose-700">{{ $message }}</p>@enderror
            </section>

            {{-- Metode Pembayaran --}}
            <section class="bg-white rounded-3xl border border-[#EFECE6] p-6 sm:p-7">
                <h2 class="font-serif text-2xl text-[#1C1917]">Metode Pembayaran</h2>
                <div class="mt-5 flex items-center gap-4 rounded-2xl border border-[#1C1917] bg-[#FAF8F5] px-5 py-4">
                    <span class="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-[#EDE7DF] text-[#57534E]">
                        <svg class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><path d="M3 21h18M5 21V10m14 11V10M9 21V10m6 11V10M3 10l9-6 9 6"/></svg>
                    </span>
                    <span>
                        <span class="block text-sm text-[#1C1917]">Transfer Bank</span>
                        <span class="block text-xs text-[#78716C]">Instruksi dan unggah bukti transfer tersedia setelah pesanan dibuat.</span>
                    </span>
                </div>
            </section>
        </div>

        {{-- Ringkasan --}}
        <div class="bg-white rounded-3xl border border-[#EFECE6] p-6 sm:p-7 lg:sticky lg:top-28">
            <h2 class="font-serif text-2xl text-[#1C1917]">Ringkasan Pesanan</h2>
            <dl class="mt-6 space-y-3 text-sm">
                <div class="flex justify-between">
                    <dt class="text-[#78716C]">Subtotal</dt>
                    <dd>{{ \App\Support\Rupiah::format($subtotal) }}</dd>
                </div>
                <div class="flex justify-between">
                    <dt class="text-[#78716C]">Ongkos kirim</dt>
                    <dd id="shipping-fee">{{ \App\Support\Rupiah::format($couriers[$selected]['fee'] ?? 0) }}</dd>
                </div>
                <div class="flex justify-between pt-4 border-t border-[#EFECE6] text-base font-semibold">
                    <dt>Total</dt>
                    <dd id="grand-total">{{ \App\Support\Rupiah::format($subtotal + ($couriers[$selected]['fee'] ?? 0)) }}</dd>
                </div>
            </dl>
            <button id="submit-order" type="submit" class="mt-6 w-full rounded-full bg-[#222222] text-white text-sm font-medium py-3.5 hover:bg-black transition-colors disabled:opacity-60">Buat Pesanan</button>
        </div>
    </form>
</div>
@endsection

@push('scripts')
<script>
    const subtotal = {{ $subtotal }};
    const rupiah = (n) => 'Rp' + n.toLocaleString('id-ID');
    const radios = document.querySelectorAll('input[name=courier]');

    const update = () => {
        const fee = Number(document.querySelector('input[name=courier]:checked').dataset.fee);
        document.getElementById('shipping-fee').textContent = rupiah(fee);
        document.getElementById('grand-total').textContent = rupiah(subtotal + fee);
    };

    radios.forEach((r) => r.addEventListener('change', update));
    update();

    document.getElementById('checkout-form').addEventListener('submit', () => {
        document.getElementById('submit-order').disabled = true;
    });
</script>
@endpush