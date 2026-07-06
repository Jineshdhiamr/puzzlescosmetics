<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <link rel="icon" type="image/png" href="{{asset('logo/' . $general_setting->site_logo)}}" />
    <title>{{$general_setting->site_title}} - Invoice {{$lims_sale_data->reference_no}}</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <style type="text/css">
        /* RESET & BASE */
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Ubuntu', sans-serif; background: #eee; color: #000; -webkit-print-color-adjust: exact; print-color-adjust: exact; font-size: 11px; }

        /* STRICT A4 & PRINT RULES */
        @media print {
            @page { size: A4 portrait; margin: 10mm; }
            body { background: white; width: 210mm; }
            .no-print { display: none !important; }
            .header {
                position: fixed;
                top: 0;
                left: 10mm;
                width: 190mm;
                height: 280px; /* Keep header content height same */
                background: white;
                z-index: 1000;
                display: block !important;
            }
            .content { margin-top: 0; width: 100%; }
            thead { display: table-header-group; }
            .header-spacer { height: 295px !important; border: none !important; } /* ADDED 15px GAP */
            tr { page-break-inside: avoid; }
            .page-break { page-break-after: always; height: 0; }
        }

        /* LAYOUT COMPONENTS */
        .invoice {
            width: 210mm;
            min-height: 297mm;
            margin: 0 auto;
            background: white;
            padding: 0 10mm 130px 10mm; /* ADDED BOTTOM PADDING FOR FOOTER */
            position: relative;
        }
        .text-center { text-align: center !important; }
        .text-right { text-align: right !important; }
        .bold { font-weight: bold; }
        .italic { font-style: italic; }

        /* FOOTER REPEAT LOGIC */
        .footer-repeat {
            position: fixed;
            bottom: 0;
            left: 10mm;
            width: 190mm;
            height: 120px;
            background: white;
            z-index: 1000;
            display: block;
        }
        @media screen {
            .footer-repeat { position: relative; margin-top: 10px; left: 0; width: 100%; }
        }

        /* HEADER DESIGN - EXACT MATCH */
        .header-top { text-align: center; }
        .company-name { font-size: 18px; font-weight: bold; margin-top: 5px; text-transform: uppercase; }
        .tax-invoice-line {
            display: flex;
            justify-content: center;
            position: relative;
            margin-top: 5px;
        }
        .tax-invoice-text { font-weight: bold; font-style: italic; font-size: 14px; text-transform: uppercase; }
        .warehouse-info { position: absolute; right: 0; top: 0; font-weight: bold; text-transform: uppercase; }
        
        .divider { border-bottom: 1px solid #777; width: 100%; margin: 5px 0; }

        .meta-line {
            display: flex;
            justify-content: space-between;
            padding: 2px 0;
            font-size: 12px;
            margin-bottom: 2px;
        }

        /* FROM & TO BOXES - DETAILED */
        .from-to-container {
            display: flex;
            width: 100%;
            border: 1px solid #000;
            margin-top: 2px;
        }
        .from-box, .to-box {
            width: 50%;
            padding: 8px;
            font-size: 11px;
            line-height: 1.4;
        }
        .from-box { border-right: 1px solid #000; }
        .box-title-label { font-weight: bold; font-size: 12px; margin-bottom: 2px; }

        /* TABLE STYLES */
        .invoice-table {
            width: 100%;
            border-collapse: collapse;
            table-layout: fixed;
        }
        .invoice-table th, .invoice-table td {
            border: 1px solid #000;
            padding: 4px;
        }
        .invoice-table th {
            background-color: #f2f2f2;
            text-align: center;
            font-weight: bold;
            padding: 6px 4px;
        }

        /* FOOTER COMPONENTS */
        .footer-tables {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
            page-break-inside: avoid;
        }
        .gst-analysis { width: 55%; }
        .summary-box { width: 42%; }
        
        .footer-grid {
            width: 100%;
            border-collapse: collapse;
        }
        .footer-grid th, .footer-grid td {
            border: 1px solid #000;
            padding: 4px;
        }
        .footer-grid th { background: #f9f9f9; text-align: left; }

        .signature-section {
            display: flex;
            justify-content: space-between;
            margin-top: 8px;
            border: 1px solid #000;
            min-height: 100px;
            page-break-inside: avoid;
        }
        .note-box {
            flex: 1;
            border-right: 1px solid #000;
            padding: 8px;
            font-size: 10px;
        }
        .signature-box {
            flex: 1;
            padding: 10px;
            text-align: center;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .btn { padding: 6px 12px; text-decoration: none; border: none; display: inline-block; margin: 2px; cursor: pointer; border-radius: 4px; font-weight: bold; font-size: 12px; }
        .btn-info { background: #999; color: #fff; }
        .btn-primary { background: #6449e7; color: #fff; width: 100%; }
        .btn-success { background: #25d366; color: #fff; }

        @media screen {
            .header-spacer { display: none; }
            .header { margin-bottom: 10px; }
        }
    </style>
</head>

<body>

    <div class="no-print" style="max-width: 210mm; margin: 5px auto; text-align: center;">
        <div style="display: flex; gap: 8px; justify-content: center;">
            <a href="{{url()->previous()}}" class="btn btn-info">Back</a>
            <button onclick="window.print();" class="btn btn-primary" style="max-width: 150px;">Print Invoice</button>
            @php
                $wa_number = null;
                if ($lims_customer_data->phone_number) {
                    $wa_number = preg_replace('/[^0-9]/', '', $lims_customer_data->phone_number);
                    if (strlen($wa_number) == 10) { $wa_number = '91' . $wa_number; }
                    $wa_message = "Invoice " . $lims_sale_data->reference_no . " - Total: " . number_format($lims_sale_data->grand_total, 0);
                }
            @endphp
            @if($wa_number)
            <a href="https://wa.me/{{ $wa_number }}?text={{ urlencode($wa_message) }}" target="_blank" class="btn btn-success">WhatsApp</a>
            @endif
        </div>
    </div>

    <!-- MAIN INVOICE CONTAINER -->
    <div class="invoice">

        <div class="header">
            <!-- Exact Match Header -->
            <div class="header-top">
                <img src="uploaded_header_image_path" style="height: 60px; max-width: 100%; object-fit: contain;" onerror="this.src='{{asset('logo/' . $general_setting->site_logo)}}';" />
                <div class="company-name">{{$lims_biller_data->company_name}}</div>
            </div>

            <div class="tax-invoice-line">
                <div class="tax-invoice-text italic">TAX INVOICE</div>
                <div class="warehouse-info">Warehouse: {{$lims_warehouse_data->name}}</div>
            </div>

            <div class="divider"></div>

            <div class="meta-line">
                <div class="bold">Invoice No: {{$lims_sale_data->reference_no}}</div>
                <div class="bold">Date: {{date('Y-m-d', strtotime($lims_sale_data->created_at))}}</div>
            </div>

            <div class="from-to-container">
                <div class="from-box">
                    <div class="box-title-label">From:</div>
                    <div class="bold">{{$lims_biller_data->company_name}}</div>
                    <div>Address: {{$lims_warehouse_data->address}}</div>
                    <div>GSTIN/UIN : {{$general_setting->gst_number ?? ''}}</div>
                    <div>State Name : GUJARAT, Code :24</div>
                    <div>Phone Number: {{$lims_warehouse_data->phone}}</div>
                    <div style="text-transform: none;">E-Mail : Jkindiaenterprise@Gmail.Com</div>
                </div>
                <div class="to-box">
                    <div class="box-title-label">To:</div>
                    <div class="bold">{{$lims_customer_data->name}}</div>
                    <div>Address: {{$lims_customer_data->address ?? 'N/A'}}</div>
                    <div>GSTIN/UIN : {{$lims_customer_data->tax_no ?? ''}}</div>
                    <div>State Name : , Code :</div>
                    <div>Phone Number: {{$lims_customer_data->phone_number}}</div>
                    <div style="text-transform: none;">E-Mail : </div>
                </div>
            </div>
        </div>

        <div class="content">
            @php
                $chunks = $lims_product_sale_data->chunk(13); // Adjusted for taller header
                $sr_no = 1; $total_qty = 0; $total_tax = 0; $total_discount = 0; $total_subtotal = 0;
                $tax_summary = [];
            @endphp

            @foreach($chunks as $index => $chunk)
                @php 
                    $page_qty = 0; $page_tax = 0; $page_discount = 0; $page_subtotal = 0; 
                @endphp
                <table class="invoice-table">
                    <thead>
                        <!-- Fixed Header Spacer -->
                        <tr><th colspan="8" class="header-spacer" style="border: none !important; background: transparent !important; padding: 0 !important;"></th></tr>
                        <tr>
                            <th style="width: 35px;">No.</th>
                            <th>Product Description</th>
                            <th style="width: 60px;">HSN</th>
                            <th style="width: 45px;">Qty</th>
                            <th style="width: 75px;">Price</th>
                            <th style="width: 85px;">GST</th>
                            <th style="width: 70px;">Disc.</th>
                            <th style="width: 95px;">Total</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($chunk as $psd)
                            @php
                                $p = \App\Product::find($psd->product_id);
                                $name = $p->name;
                                if($psd->variant_id) { $v = \App\Variant::find($psd->variant_id); if($v) $name .= ' ['.$v->name.']'; }
                                
                                // Incremental Global Totals
                                $total_qty += $psd->qty;
                                $total_tax += $psd->tax;
                                $total_discount += $psd->discount;
                                $total_subtotal += $psd->total;
                                
                                // Page-specific Totals
                                $page_qty += $psd->qty;
                                $page_tax += $psd->tax;
                                $page_discount += $psd->discount;
                                $page_subtotal += $psd->total;

                                if($psd->tax_rate > 0) {
                                    $tax_summary[$psd->tax_rate] = ($tax_summary[$psd->tax_rate] ?? 0) + $psd->tax;
                                }
                            @endphp
                            <tr>
                                <td class="text-center">{{$sr_no}}</td>
                                <td>{{$name}}</td>
                                <td class="text-center">{{$p->hsn_code}}</td>
                                <td class="text-center">{{$psd->qty}}</td>
                                <td class="text-right">{{number_format($psd->net_unit_price, 0)}}</td>
                                <td class="text-right">{{number_format($psd->tax, 0)}} ({{$psd->tax_rate}}%)</td>
                                <td class="text-right">{{number_format($psd->discount, 0)}}</td>
                                <td class="text-right">{{number_format($psd->total, 0)}}</td>
                            </tr>
                            @php $sr_no++; @endphp
                        @endforeach

                        <!-- Page-wise Totals Row (On Every Page) -->
                        <tr class="bold" style="background: #fafafa; border-top: 1px solid #777;">
                            <td colspan="3" class="text-right">Page Total:</td>
                            <td class="text-center">{{$page_qty}}</td>
                            <td></td>
                            <td class="text-right">{{number_format($page_tax, 0)}}</td>
                            <td class="text-right">{{number_format($page_discount, 0)}}</td>
                            <td class="text-right">{{number_format($page_subtotal, 0)}}</td>
                        </tr>

                        @if($loop->last)
                        <!-- Final Grand Totals Row (Final Page Only) -->
                        <tr class="bold" style="background: #eee; border-top: 2px solid #000;">
                            <td colspan="3" class="text-right">Grand Total:</td>
                            <td class="text-center">{{$total_qty}}</td>
                            <td></td>
                            <td class="text-right">{{number_format($total_tax, 0)}}</td>
                            <td class="text-right">{{number_format($total_discount, 0)}}</td>
                            <td class="text-right">{{number_format($total_subtotal, 0)}}</td>
                        </tr>
                        @endif
                    </tbody>
                    <tfoot>
                        <!-- Footer Spacer to prevent overlap with fixed footer -->
                        <tr><td colspan="8" style="height: 120px; border: none !important;"></td></tr>
                    </tfoot>
                </table>
                @if(!$loop->last)
                    <div class="page-break"></div>
                @endif
            @endforeach

            <!-- GST Breakdown & Summary -->
            <div class="footer-tables">
                <div class="gst-analysis">
                    <!-- GST Analysis Table -->
                    <table class="footer-grid">
                        @if($general_setting->state == 1)
                        <tr>
                            <td class="bold" style="width: 50px;">SGST</td>
                            <td>
                                @foreach($tax_summary as $rate => $tax)
                                    <span style="margin-right: 15px;">{{$rate/2}}% : {{number_format($tax/2, 0)}}</span>
                                @endforeach
                            </td>
                            <td class="text-right bold" style="width: 80px;">{{number_format($total_tax/2, 0)}}</td>
                        </tr>
                        <tr>
                            <td class="bold">CGST</td>
                            <td>
                                @foreach($tax_summary as $rate => $tax)
                                    <span style="margin-right: 15px;">{{$rate/2}}% : {{number_format($tax/2, 0)}}</span>
                                @endforeach
                            </td>
                            <td class="text-right bold">{{number_format($total_tax/2, 0)}}</td>
                        </tr>
                        @else
                        <tr>
                            <td class="bold" style="width: 50px;">IGST</td>
                            <td>
                                @foreach($tax_summary as $rate => $tax)
                                    <span style="margin-right: 15px;">{{$rate}}% : {{number_format($tax, 0)}}</span>
                                @endforeach
                            </td>
                            <td class="text-right bold" style="width: 80px;">{{number_format($total_tax, 0)}}</td>
                        </tr>
                        @endif
                    </table>

                    <!-- Payment Details Table -->
                    @if(count($lims_payment_data) > 0)
                    <table class="footer-grid" style="margin-top: 5px;">
                        <thead>
                            <tr style="background: #f2f2f2;">
                                <th style="width: 30px;">No.</th>
                                <th>Rec. Amount</th>
                                <th>Pay Amount</th>
                                <th>Mode</th>
                                <th>Note</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach($lims_payment_data as $key => $payment)
                            <tr>
                                <td class="text-center">{{$key + 1}}</td>
                                <td class="text-right">{{number_format($payment->amount + $payment->change, 0)}}</td>
                                <td class="text-right">{{number_format($payment->amount, 0)}}</td>
                                <td class="text-center">{{$payment->paying_method}}</td>
                                <td>{{$payment->payment_note ?? '-'}}</td>
                            </tr>
                            @endforeach
                        </tbody>
                    </table>
                    @endif
                </div>

                <div class="summary-box">
                    <table class="footer-grid">
                        <tr><td>Taxable Amount:</td><td class="text-right">{{number_format($total_subtotal - $total_tax, 0)}}</td></tr>
                        <tr><td>Total Tax:</td><td class="text-right">{{number_format($total_tax, 0)}}</td></tr>
                        <tr class="bold" style="font-size: 14px; color: #000;">
                            <td>Grand Total:</td><td class="text-right">{{number_format($lims_sale_data->grand_total, 0)}}</td>
                        </tr>
                        @if($lims_sale_data->is_qr)
                        <tr>
                            <td colspan="2" class="text-center" style="padding: 10px 0;">
                                <div class="bold" style="margin-bottom: 5px; font-size: 12px; color: #2c3e50;">SCAN TO PAY VIA UPI</div>
                                @php
                                    $upi_id = "9537553353@hdfc";
                                    $payee_name = "JK_INDIA";
                                    $amount = number_format($lims_sale_data->grand_total, 0, '.', '');
                                    $ref = $lims_sale_data->reference_no;
                                    $upi_uri = "upi://pay?pa=$upi_id&pn=" . urlencode($payee_name) . "&am=$amount&cu=INR&tn=" . urlencode("Inv-$ref");
                                    $qr_url = "https://api.qrserver.com/v1/create-qr-code/?size=120x120&data=" . urlencode($upi_uri);
                                @endphp
                                <img src="{{$qr_url}}" style="width: 120px; height: 120px; border: 1px solid #eee; padding: 5px; border-radius: 4px;" alt="UPI QR Code" />
                                <div style="font-size: 9px; margin-top: 4px; color: #777;">UPI ID: {{$upi_id}}</div>
                            </td>
                        </tr>
                        @endif
                        <tr>
                            <td colspan="2" style="font-size: 10px; text-transform: none;">
                                <strong>Amount in Words:</strong> {{ucwords(str_replace("-", " ", $numberInWords))}} Only
                            </td>
                        </tr>
                    </table>
                    <div style="margin-top: 4px; border: 1px solid #000; padding: 5px; display: flex; justify-content: space-between; font-size: 11px;">
                        <span><strong>Paid:</strong> {{number_format($lims_sale_data->paid_amount, 0)}}</span>
                        <span><strong>Due Payment:</strong> {{number_format($lims_sale_data->grand_total - $lims_sale_data->paid_amount, 0)}}</span>
                    </div>
                </div>
            </div>

            <!-- REPEATING FOOTER SECTION -->
            <div class="footer-repeat">
                <div class="signature-section" style="margin-top: 0;">
                    <div class="note-box">
                        <strong>Note:</strong><br>
                        1. Our responsibility ceases when the goods leave our Shop.<br>
                        2. Goods once sold will not be taken back.<br>
                        3. All disputes are subject to Bardoli jurisdiction only.
                        @if($lims_sale_data->sale_note) <br><strong>Remark:</strong> {{$lims_sale_data->sale_note}} @endif
                    </div>
                    <div class="signature-box">
                        <div class="bold">For {{$lims_biller_data->company_name}}</div>
                        <div style="border-top: 1px solid #000; padding-top: 5px; margin-top: 40px;" class="bold">Authorized Signatory</div>
                    </div>
                </div>
            </div>

            <div class="text-center bold" style="margin-top: 15px; font-size: 10px; page-break-inside: avoid;"> ~ Thank You ~ </div>
        </div>
    </div>

    <script type="text/javascript">
        localStorage.clear();
    </script>
</body>
</html>