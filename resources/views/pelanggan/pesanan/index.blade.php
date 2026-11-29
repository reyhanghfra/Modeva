@extends('layouts.customer')

@section('title', 'Lacak Pesanan - MODEVA')

@section('content')
    <div class="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8 py-12 sm:py-16">
        @if (session('success'))
        <div class="mt-8 bg-emerald-50 text-emerald-800 text-sm p-3 rounded-xl text-center">{{ session('success') }}</div>
    @endif
    @if ($errors->any())
        <div class="mt-8 bg-rose-50 text-rose-800 text-sm p-3 rounded-xl text-center">{{ $errors->first() }}</div>
    @endif
    <div class="text-center">
        <p class="text-xs tracking-[0.3em] uppercase text-[#78716C]">Status Pesanan</p>
        <h1 class="font-serif text-5xl sm:text-6xl font-semibold text-[#1C1917] mt-4">Lacak Pesanan</h1>
        <p class="mt-4 text-[#78716C]">Pantau perjalanan pesanan Anda secara real time.</p>
    </div>

    @if (! $order)
        <div class="mt-12 bg-white border border-[#EFECE6] rounded-3xl p-12 text-center text-[#78716C]">
            <p>Belum ada pesanan.</p>
            <a href="{{ route('products.index') }}" class="inline-block mt-5 px-7 py-3 rounded-full bg-[#222222] text-white text-sm font-medium hover:bg-black transition-colors">Mulai Belanja</a>
        </div>
    @else
        @php
            $fmt = fn ($d) => $d?->locale('id')->translatedFormat('d M, H.i');
            $verifiedAt = $order->latestPayment?->verified_at;
            $steps = [
                ['Pesanan dibuat', $order->created_at],
                ['Pembayaran diverifikasi', $verifiedAt],
                ['Sedang diproses', $verifiedAt],
                ['Dikirim', $order->shipment?->shipped_at],
                ['Selesai', $order->shipment?->delivered_at ?? ($order->status === 'selesai' ? $order->updated_at : null)],
            ];
            $done = match ($order->status) {
                'diproses' => 3,
                'dikirim' => 4,
                'selesai' => 5,
                default => 1,
            };
            $customer = $order->user->customer;
        @endphp

        @if ($orders->count() > 1)
            <div class="flex flex-wrap justify-center gap-2 mt-10">
                @foreach ($orders as $number)
                    <a href="{{ route('pelanggan.orders.history', ['order' => $number]) }}"
                       class="px-4 py-2 rounded-full text-xs border transition-colors {{ $number === $order->order_number ? 'bg-[#1C1917] text-white border-[#1C1917]' : 'border-[#D0C5B8] text-[#57534E] hover:bg-white' }}">{{ $number }}</a>
                @endforeach
            </div>
        @endif

        <div class="mt-10 bg-white border border-[#EFECE6] rounded-3xl overflow-hidden">
            {{-- Ringkasan status --}}
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 p-6 sm:p-8 border-b border-[#EFECE6]">
                <div class="sm:w-1/3">
                    <p class="text-xs text-[#A8A29E]">Nomor pesanan</p>
                    <p class="mt-1 font-semibold text-[#1C1917]">#{{ $order->order_number }}</p>
                </div>
                <div class="sm:w-1/3 sm:text-center">
                    <x-status-badge :variant="$order->status_variant" :label="$order->status_label" />
                </div>
                <div class="sm:w-1/3 sm:text-right">
                    <p class="text-xs text-[#A8A29E]">Tanggal pesanan</p>
                    <p class="mt-1 font-semibold text-[#1C1917]">{{ $order->created_at->locale('id')->translatedFormat('d F Y') }}</p>
                </div>
            </div>

            {{-- Linimasa --}}
            @if ($order->status === 'dibatalkan')
                <p class="p-10 text-center text-sm text-[#78716C]">Pesanan ini telah dibatalkan.</p>
            @else
                <ol class="grid grid-cols-5 px-2 sm:px-8 py-8 sm:py-10">
                    @foreach ($steps as $i => [$label, $at])
                        @php $isDone = $i < $done; @endphp
                        <li class="relative flex flex-col items-center text-center px-1">
                            @unless ($loop->last)
                                <span class="absolute top-4 left-1/2 w-full h-0.5 {{ $i + 1 < $done ? 'bg-[#1C1917]' : 'bg-[#E7E0D7]' }}"></span>
                            @endunless
                            <span class="relative z-10 flex h-8 w-8 items-center justify-center rounded-full border text-xs font-medium {{ $isDone ? 'bg-[#1C1917] border-[#1C1917] text-white' : 'bg-white border-[#D0C5B8] text-[#78716C]' }}">
                                @if ($isDone)
                                    <x-icon name="check" class="w-4 h-4" />
                                @else
                                    {{ $i + 1 }}
                                @endif
                            </span>
                            <p class="mt-3 text-[11px] sm:text-sm leading-tight font-medium {{ $isDone ? 'text-[#1C1917]' : 'text-[#78716C]' }}">{{ $label }}</p>
                            <p class="mt-1 text-[10px] sm:text-xs text-[#A8A29E]">{{ $isDone ? ($fmt($at) ?? '-') : 'Menunggu' }}</p>
                        </li>
                    @endforeach
                </ol>
            @endif

            {{-- Konfirmasi pesanan diterima --}}
            @if ($order->status === 'dikirim')
                <div class="border-t border-[#EFECE6] bg-[#FAF8F5] px-6 sm:px-8 py-6 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                    <div>
                        <p class="text-sm font-semibold text-[#1C1917]">Sudah menerima pesanan?</p>
                        <p class="mt-1 text-xs text-[#78716C]">Pastikan produk sudah sampai dan dalam kondisi baik sebelum mengonfirmasi.</p>
                    </div>
                    <form method="POST"
                          action="{{ route('pelanggan.orders.complete', $order) }}"
                          onsubmit="return confirm('Konfirmasi bahwa pesanan sudah diterima dalam kondisi baik?')">
                        @csrf
                        @method('PATCH')
                        <button type="submit" class="px-7 py-3 rounded-full bg-[#222222] text-white text-sm font-medium hover:bg-black transition-colors">
                            Pesanan Diterima
                        </button>
                    </form>
                </div>
            @endif

            {{-- Detail --}}
            <div class="grid md:grid-cols-3 border-t border-[#EFECE6] divide-y md:divide-y-0 md:divide-x divide-[#EFECE6]">
                <div class="p-6 sm:p-8">
                    <h2 class="text-sm text-[#1C1917]">Informasi Pengiriman</h2>
                    <p class="mt-4 text-xs leading-relaxed text-[#78716C] whitespace-pre-line">{{ $order->shipping_address ?? '-' }}</p>
                </div>

                <div class="p-6 sm:p-8">
                    <h2 class="text-sm text-[#1C1917]">Kurir</h2>
                    <p class="mt-4 text-xs font-semibold text-[#1C1917]">{{ $order->shipment?->courier ?? 'Belum ditentukan' }}</p>
                    @if ($order->shipment?->tracking_number)
                        <p class="mt-2 text-xs text-[#78716C]">Nomor resi: <span class="font-medium text-[#1C1917]">{{ $order->shipment->tracking_number }}</span></p>
                    @else
                        <p class="mt-2 text-xs text-[#78716C]">Nomor resi akan tersedia setelah pesanan dikirim.</p>
                    @endif
                </div>

                <div class="p-6 sm:p-8">
                    <h2 class="text-sm text-[#1C1917]">Ringkasan</h2>
                    <div class="mt-4">
                        @foreach ($order->items as $item)
                            @php
                                $path = $images[$item->product_id] ?? null;
                                $src = $path && \Illuminate\Support\Facades\Storage::disk('public')->exists($path)
                                    ? \Illuminate\Support\Facades\Storage::url($path)
                                    : null;
                            @endphp
                            <div class="flex items-center gap-4 {{ $loop->first ? '' : 'mt-4' }}">
                                <div class="h-16 w-16 shrink-0 rounded-lg overflow-hidden bg-[#EDE7DF]">
                                    @if ($src)
                                        <img src="{{ $src }}" alt="{{ $item->product_name }}" class="h-full w-full object-cover">
                                    @endif
                                </div>
                                <div class="min-w-0">
                                    <p class="text-xs font-semibold text-[#1C1917] truncate">{{ $item->product_name }}</p>
                                    <p class="mt-1 text-xs text-[#78716C]">{{ $item->variant ? $item->variant . ' · ' : '' }}{{ $item->quantity }} item</p>
                                </div>
                            </div>
                        @endforeach
                    </div>
                    <div class="mt-5 pt-4 border-t border-[#EFECE6] flex justify-between text-xs">
                        <span class="text-[#78716C]">Total</span>
                        <span class="font-semibold text-[#1C1917]">{{ $order->formatted_total }}</span>
                    </div>
                </div>
            </div>
        </div>
    @endif
</div>
@endsection