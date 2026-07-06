<!DOCTYPE html>
<html>

<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <style>
        @page {
            size: A4;
            margin: 0.8cm;
        }

        html, body, table, tr, td, th, div, span, p, h1, h2, h3, h4, h5, h6 {
            font-family: 'DejaVu Sans', sans-serif;
            box-sizing: border-box;
        }

        html, body {
            background-color: #090d16; /* Deep dark canvas */
            color: #e2e8f0;
            margin: 0;
            padding: 0;
        }

        .product-page {
            box-sizing: border-box;
            border: 1px solid #1e293b;
            border-top: 6px solid #d97706; /* Antique gold bar */
            padding: 15px 15px 40px 15px;
            background-color: #0f172a; /* Card background */
            height: 262mm;
            position: relative;
            page-break-inside: avoid;
            page-break-after: always;
        }

        .product-page.last-page {
            page-break-after: avoid;
        }

        .page-content {
            box-sizing: border-box;
            height: 100%;
        }

        .watermark-container {
            position: absolute;
            top: 30%;
            left: 10%;
            width: 80%;
            text-align: center;
            z-index: -1000;
            opacity: 0.03;
        }

        .watermark-logo {
            width: 350px;
            height: auto;
            display: inline-block;
        }

        /* Header Area */
        .header-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 5px;
        }

        .header-table td {
            padding: 0;
            border: none;
        }

        .header-logo {
            text-align: left;
            vertical-align: middle;
        }

        .header-subtitle {
            text-align: right;
            vertical-align: middle;
        }

        .logo-img {
            max-height: 30px;
            max-width: 140px;
            display: block;
            background-color: #ffffff;
            padding: 2px 5px;
            border-radius: 4px;
        }

        .site-title {
            font-size: 16px;
            font-weight: 800;
            color: #ffffff;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .catalog-subtitle {
            font-size: 8px;
            color: #fbbf24;
            text-transform: uppercase;
            letter-spacing: 0.12em;
            font-weight: bold;
            border: 1px solid #fbbf24;
            padding: 2px 6px;
            border-radius: 3px;
        }

        .header-divider {
            border-top: 1px solid #1e293b;
            margin-top: 6px;
            margin-bottom: 10px;
        }

        /* Grid Layout */
        .products-grid {
            width: 100%;
            border-collapse: collapse;
            margin: 0;
        }

        .products-grid td {
            padding: 0;
            border: none;
        }

        .product-cell {
            width: 50%;
            padding: 8px;
            vertical-align: top;
        }

        .product-cell.empty {
            width: 50%;
        }

        .product-box {
            border: 1px solid #1e293b;
            background-color: #0b0f19;
            border-radius: 8px;
            padding: 15px;
            height: 410px; /* Significantly larger boxes to fill the page */
            text-align: center;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.15);
        }

        .image-container {
            width: 230px;
            height: 230px;
            margin: 0 auto 10px auto;
            text-align: center;
            line-height: 230px;
            border: 1px solid #1e293b;
            background-color: #1e293b;
            border-radius: 6px;
            overflow: hidden;
        }

        .product-img {
            vertical-align: middle;
            max-width: 230px;
            max-height: 230px;
            width: auto;
            height: auto;
            border-radius: 4px;
        }

        .product-name {
            font-size: 13px;
            font-weight: 800;
            color: #ffffff;
            text-align: center;
            text-transform: uppercase;
            letter-spacing: 0.03em;
            margin: 6px 0;
            line-height: 1.3;
            height: 34px;
            overflow: hidden;
        }

        .details-container {
            margin-top: 8px;
            background-color: #0f172a;
            border-radius: 6px;
            padding: 6px 10px;
            border: 1px solid #1e293b;
        }

        .details-table {
            width: 100%;
            border-collapse: collapse;
        }

        .details-table td {
            border: none;
            padding: 4px 6px;
            border-bottom: 1px solid #1e293b;
        }

        .details-table tr:last-child td {
            border-bottom: none;
        }

        .details-table td.label {
            width: 40%;
            font-weight: bold;
            color: #94a3b8;
            text-align: left;
            text-transform: uppercase;
            font-size: 9px;
            letter-spacing: 0.05em;
        }

        .details-table td.value {
            width: 60%;
            color: #f8fafc;
            text-align: right;
            font-size: 11px;
            font-weight: 500;
        }

        .details-table td.price {
            font-size: 13px;
            font-weight: 800;
            color: #fbbf24;
        }

        .badge {
            background-color: #1e293b;
            color: #f8fafc;
            padding: 2px 6px;
            border-radius: 3px;
            font-size: 9px;
            font-weight: bold;
            border: 1px solid #334155;
        }

        .pdf-footer {
            position: absolute;
            bottom: 15px;
            left: 15px;
            right: 15px;
            text-align: center;
            font-size: 8px;
            color: #64748b;
            border-top: 1px dashed #1e293b;
            padding-top: 8px;
        }
    </style>
</head>

<body>
    @php
        $currency = \App\Currency::find($general_setting->currency);
        $currency_code = $currency ? $currency->code : 'INR';
        $currency_symbols = [
            'INR' => '&#8377;', // ₹
            'USD' => '$',
            'EUR' => '&euro;',
            'GBP' => '&pound;',
            'JPY' => '&yen;',
        ];
        $currency_symbol = $currency_symbols[$currency_code] ?? $currency_code;
        
        $chunks = $items->chunk(4);
    @endphp

    @foreach($chunks as $page_index => $page_items)
        <div class="product-page {{ $loop->last ? 'last-page' : '' }}">
            <div class="page-content">
                <!-- Watermark Logo -->
                @if($logo_base64)
                    <div class="watermark-container">
                        <img src="{{ $logo_base64 }}" class="watermark-logo">
                    </div>
                @endif

                <!-- Header Area (Logo / Site Title) -->
                <table class="header-table">
                    <tr>
                        <td class="header-logo">
                            @if($logo_base64)
                                <img src="{{$logo_base64}}" class="logo-img">
                            @else
                                <span class="site-title">{{$general_setting->site_title}}</span>
                            @endif
                        </td>
                        <td class="header-subtitle">
                            <span class="catalog-subtitle">Product Specification Sheet</span>
                        </td>
                    </tr>
                </table>
                <div class="header-divider"></div>

                <!-- Products 2x2 Grid -->
                <table class="products-grid">
                    @foreach($page_items->chunk(2) as $row_items)
                        <tr>
                            @foreach($row_items as $item)
                                @php
                                    $product = $item->product ?? $item->product; // Works for both CatalogItem and CartItem
                                    $images = explode(',', $product->image);
                                    $first_image = trim($images[0] ?? '');
                                    if (empty($first_image) || $first_image === 'z3.jpg') {
                                        $first_image = 'zummXD2dvAtI.png';
                                    }
                                    $img_path = base_path('public/images/product/' . $first_image);
                                    if (!file_exists($img_path) || is_dir($img_path)) {
                                        $img_path = base_path('public/images/product/zummXD2dvAtI.png');
                                    }
                                    $rotation = $item->rotation ?? 0;
                                    $rotation = ($rotation + 90) % 360;

                                    // Generate physically rotated image base64
                                    $img_base64 = '';
                                    if (file_exists($img_path)) {
                                        $mime = mime_content_type($img_path);
                                        $data = file_get_contents($img_path);
                                        if ($rotation != 0) {
                                            $image = null;
                                            if (strpos($mime, 'jpeg') !== false || strpos($mime, 'jpg') !== false) {
                                                $image = @imagecreatefromjpeg($img_path);
                                            } elseif (strpos($mime, 'png') !== false) {
                                                $image = @imagecreatefrompng($img_path);
                                            } elseif (strpos($mime, 'gif') !== false) {
                                                $image = @imagecreatefromgif($img_path);
                                            }
                                            
                                            if ($image) {
                                                $bgColor = imagecolorallocatealpha($image, 0, 0, 0, 127);
                                                $rotatedImage = imagerotate($image, -$rotation, $bgColor);
                                                if ($rotatedImage) {
                                                    imagesavealpha($rotatedImage, true);
                                                    imagealphablending($rotatedImage, false);
                                                    ob_start();
                                                    if (strpos($mime, 'png') !== false) {
                                                        imagepng($rotatedImage);
                                                    } else {
                                                        imagejpeg($rotatedImage, null, 90);
                                                    }
                                                    $rotatedData = ob_get_clean();
                                                    imagedestroy($rotatedImage);
                                                    $img_base64 = 'data:' . $mime . ';base64,' . base64_encode($rotatedData);
                                                }
                                                imagedestroy($image);
                                            }
                                        }
                                        
                                        if (empty($img_base64)) {
                                            $img_base64 = 'data:' . $mime . ';base64,' . base64_encode($data);
                                        }
                                    }
                                @endphp
                                <td class="product-cell">
                                    <div class="product-box">
                                        <!-- Product Image Container -->
                                        <div class="image-container">
                                            <img src="{{ $img_base64 }}" class="product-img">
                                        </div>

                                        <!-- Product Name -->
                                        <div class="product-name">{{ $product->name }}</div>

                                        <!-- Details Table -->
                                        <div class="details-container">
                                            <table class="details-table">
                                                <tr>
                                                    <td class="label">Code</td>
                                                    <td class="value"><span class="badge">{{ $product->code }}</span></td>
                                                </tr>
                                                <tr>
                                                    <td class="label">Category</td>
                                                    <td class="value">{{ $product->category->name ?? 'N/A' }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="label">Height</td>
                                                    <td class="value">{{ $product->product_height ? $product->product_height . ' IN' : 'N/A' }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="label">Price</td>
                                                    <td class="value price">{{ number_format($item->mrp, 0) }}</td>
                                                </tr>
                                            </table>
                                        </div>
                                    </div>
                                </td>
                            @endforeach

                            {{-- Pad missing column if row has only 1 item --}}
                            @if(count($row_items) == 1)
                                <td class="product-cell empty"></td>
                            @endif
                        </tr>
                    @endforeach
                </table>

                <!-- Page Footer -->
                <div class="pdf-footer">
                    Page {{ $page_index + 1 }} of {{ $chunks->count() }} | Generated by {{ $created_by }} | {{ $general_setting->site_title }}
                </div>
            </div>
        </div>
    @endforeach
</body>

</html>