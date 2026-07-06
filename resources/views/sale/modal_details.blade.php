<style>
    #sale-details .modal-dialog { max-width: 900px; }
    #sale-details .modal-content { border-radius: 16px; border: none; box-shadow: 0 20px 60px rgba(0,0,0,0.18); overflow: hidden; }
    #sale-details .modal-header { background: linear-gradient(135deg, #7c5cc4 0%, #5e35b1 100%); color: white; padding: 20px 28px; border: none; }
    #sale-details .modal-title { font-weight: 700; letter-spacing: 0.5px; font-size: 1rem; }
    #sale-details .close { color: white; opacity: 0.8; text-shadow: none; font-size: 1.4rem; }
    #sale-details .close:hover { opacity: 1; }
    #sale-details .btn-outline-light { border-width: 2px; font-weight: 600; font-size: 0.8rem; transition: all 0.3s; padding: 5px 14px; border-radius: 20px; }
    #sale-details .btn-outline-light:hover { background: white; color: #7c5cc4; }

    .sale-info-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(130px, 1fr)); gap: 12px; background: #f8f9fa; padding: 18px; border-radius: 12px; margin-bottom: 20px; border: 1px solid #eee; }
    .info-item { display: flex; flex-direction: column; }
    .info-label { font-size: 10px; text-transform: uppercase; color: #999; font-weight: 800; margin-bottom: 4px; letter-spacing: 0.05em; }
    .info-value { font-size: 13px; font-weight: 700; color: #333; }

    .address-card { background: white; border: 1px solid #eaeaea; padding: 18px; border-radius: 12px; height: 100%; }
    .address-card:hover { box-shadow: 0 4px 15px rgba(0,0,0,0.07); }
    .address-card h6 { color: #7c5cc4; font-weight: 800; font-size: 11px; text-transform: uppercase; margin-bottom: 12px; display: flex; align-items: center; gap: 8px; border-bottom: 1px solid #f0f0f0; padding-bottom: 10px; letter-spacing: 0.05em; }
    .address-card p { line-height: 1.7; color: #555; font-size: 0.88rem; margin-bottom: 2px; }

    /* Product Table */
    .sd-section-title { font-size: 11px; font-weight: 800; text-transform: uppercase; color: #7c5cc4; letter-spacing: 0.06em; display: flex; align-items: center; gap: 7px; margin: 22px 0 10px; padding-bottom: 8px; border-bottom: 2px solid #f0ebff; }
    .sd-product-table { width: 100%; border-collapse: separate; border-spacing: 0; margin-bottom: 0; font-size: 0.875rem; }
    .sd-product-table thead th { background: #f3f0ff; color: #5e35b1; font-weight: 700; font-size: 10.5px; text-transform: uppercase; letter-spacing: 0.05em; padding: 11px 12px; border: none; border-bottom: 2px solid #e6dfff; white-space: nowrap; }
    .sd-product-table tbody td { padding: 11px 12px; vertical-align: middle; border-bottom: 1px solid #f5f3ff; color: #333; }
    .sd-product-table tbody tr:hover { background: #faf8ff; }
    .sd-product-table tfoot td { padding: 10px 12px; font-size: 0.83rem; color: #555; border-bottom: 1px solid #f0f0f0; }
    .sd-product-table tfoot td strong { color: #333; }
    .sd-grand-total-row td { background: #f3f0ff !important; color: #5e35b1 !important; font-weight: 800 !important; font-size: 0.95rem !important; border-top: 2px solid #d8ccff !important; }
    .sd-product-name { font-weight: 600; color: #1e293b; }
    .sd-product-code { font-size: 11px; color: #94a3b8; }

    /* Payment table */
    .sd-payment-table { width: 100%; border-collapse: separate; border-spacing: 0; font-size: 0.875rem; }
    .sd-payment-table thead th { background: #f0fdf4; color: #059669; font-weight: 700; font-size: 10.5px; text-transform: uppercase; letter-spacing: 0.05em; padding: 10px 12px; border-bottom: 2px solid #d1fae5; }
    .sd-payment-table tbody td { padding: 10px 12px; border-bottom: 1px solid #f0f0f0; color: #444; }
    .sd-payment-table tbody tr:hover { background: #f0fdf4; }

    .attachment-links a { display: inline-flex; align-items: center; background: #eef2ff; color: #4f46e5; padding: 4px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; margin-right: 6px; margin-bottom: 6px; text-decoration: none; transition: all 0.2s; border: 1px solid #e0e7ff; }
    .attachment-links a:hover { background: #4f46e5; color: white; }

    .sale-modal-loading { text-align: center; padding: 40px; color: #aaa; }
    .sale-modal-loading i { font-size: 2rem; animation: spin 1s linear infinite; }
    @keyframes spin { 0%{transform:rotate(0deg)} 100%{transform:rotate(360deg)} }

    @media print {
        .d-print-none { display: none !important; }
        #sale-details .modal-content { box-shadow: none; border: none; }
    }
</style>

<div id="sale-details" tabindex="-1" role="dialog" aria-labelledby="saleDetailsModalLabel" aria-hidden="true" class="modal fade text-left">
    <div role="document" class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="saleDetailsModalLabel">{{$general_setting->site_title}} — Sale Details</h5>
                <div class="d-print-none d-flex align-items-center ml-auto" style="gap:8px;">
                    <button id="print-btn" type="button" class="btn btn-outline-light btn-sm"><i class="dripicons-print mr-1"></i> Print</button>
                    {{ Form::open(['route' => 'sale.sendmail', 'method' => 'post', 'class' => 'sendmail-form d-inline']) }}
                    <input type="hidden" name="sale_id">
                    <button class="btn btn-outline-light btn-sm"><i class="dripicons-mail mr-1"></i> Email</button>
                    {{ Form::close() }}
                    <button type="button" class="close ml-2" data-dismiss="modal" aria-label="Close" style="position:static;color:white;opacity:0.8;">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
            </div>
            <div id="sale-body" class="modal-body p-4">
                <div class="sale-modal-loading">
                    <i class="dripicons-clockwise"></i>
                    <p class="mt-3">Loading sale details...</p>
                </div>
            </div>
        </div>
    </div>
</div>
