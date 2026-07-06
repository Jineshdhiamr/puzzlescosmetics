@extends('layout.main') @section('content')
    @if(session()->has('create_message'))
        <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('create_message') }}</div>
    @endif
    @if(session()->has('edit_message'))
        <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('edit_message') }}</div>
    @endif
    @if(session()->has('import_message'))
        <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('import_message') }}</div>
    @endif
    @if(session()->has('not_permitted'))
        <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
    @endif
    @if(session()->has('message'))
        <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('message') }}</div>
    @endif

    @php
        $role_id = Auth::user()->role_id;
        $show_financials = in_array($role_id, [1, 2]);
    @endphp

    <style>
    .product-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 2rem;
        background: white;
        padding: 1.5rem 2rem;
        border-radius: 1.25rem;
        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
    }
    .product-header h2 {
        font-weight: 800;
        color: #1e293b;
        margin: 0;
        display: flex;
        align-items: center;
        gap: 0.75rem;
    }
    .product-header h2 i {
        color: #3b82f6;
        background: rgba(59, 130, 246, 0.1);
        padding: 0.75rem;
        border-radius: 0.75rem;
    }
    .action-btns .btn {
        padding: 0.6rem 1.5rem;
        font-weight: 700;
        border-radius: 0.75rem;
        transition: all 0.3s ease;
        display: inline-flex;
        align-items: center;
        gap: 0.5rem;
    }
    .btn-add-prod {
        background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
        color: white !important;
        border: none;
        box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);
    }
    .btn-add-prod:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 15px rgba(59, 130, 246, 0.4);
    }
    .btn-import-prod {
        background: white;
        color: #475569 !important;
        border: 1px solid #e2e8f0;
    }
    .btn-import-prod:hover {
        background: #f8fafc;
        border-color: #cbd5e0;
    }
    .table-container-premium {
        background: white;
        padding: 1.5rem;
        border-radius: 1.25rem;
        box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        border: 1px solid #f1f5f9;
    }
    #product-data-table {
        border-collapse: separate;
        border-spacing: 0 8px;
    }
    #product-data-table thead th {
        background: #f8fafc;
        border: none;
        color: #64748b;
        text-transform: uppercase;
        font-size: 0.75rem;
        font-weight: 800;
        letter-spacing: 0.05em;
        padding: 1rem;
    }
    #product-data-table tbody tr {
        transition: all 0.2s ease;
        box-shadow: 0 2px 4px rgba(0,0,0,0.02);
    }
    #product-data-table tbody tr:hover {
        background-color: #f1f5f9 !important;
        transform: scale(1.002);
    }
    #product-data-table td {
        padding: 1.25rem 1rem;
        vertical-align: middle;
        border-top: 1px solid #f1f5f9;
        border-bottom: 1px solid #f1f5f9;
        color: #334155;
        font-weight: 500;
    }
    #product-data-table td:first-child { border-left: 1px solid #f1f5f9; border-radius: 1rem 0 0 1rem; }
    #product-data-table td:last-child { border-right: 1px solid #f1f5f9; border-radius: 0 1rem 1rem 0; }
    
    .prod-img-wrapper {
        width: 45px;
        height: 45px;
        border-radius: 10px;
        overflow: hidden;
        border: 2px solid #fff;
        box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    }
    .prod-img-wrapper img {
        width: 100%;
        height: 100%;
        object-fit: cover;
    }

    /* DataTable Actions visible blue */
    .dt-buttons button {
        background: #f8fafc !important;
        border: 1px solid #e2e8f0 !important;
        color: #3b82f6 !important;
        border-radius: 8px !important;
        padding: 6px 12px !important;
        margin-right: 5px !important;
        transition: all 0.2s ease !important;
        font-weight: bold !important;
    }
    .dt-buttons button i { color: #3b82f6 !important; }
    .dt-buttons button:hover {
        background: #3b82f6 !important;
        color: white !important;
        border-color: #3b82f6 !important;
    }
    .dt-buttons button:hover i { color: white !important; }
    
    .dataTables_paginate .paginate_button {
        border-radius: 8px !important;
        border: 1px solid #e2e8f0 !important;
        margin: 0 2px !important;
    }
    .dataTables_paginate .paginate_button.current {
        background: #3b82f6 !important;
        color: white !important;
        border-color: #3b82f6 !important;
    }
</style>

<section class="p-4 bg-light min-vh-100">
    <div class="container-fluid">
        <div class="product-header">
            <div>
                <h2><i class="dripicons-archive"></i> Product list</h2>
                <p class="text-muted mb-0 mt-1">Manage your inventory with professional tracking.</p>
            </div>
            <div class="action-btns">
                @if(in_array("products-add", $all_permission))
                    <button type="button" class="btn btn-import-prod" data-toggle="modal" data-target="#importProduct"><i class="dripicons-copy"></i> Import</button>
                    <a href="{{route('products.create')}}" class="btn btn-add-prod"><i class="dripicons-plus"></i> Add Product</a>
                @endif
            </div>
        </div>

        <div class="table-container-premium">
            <div class="table-responsive">
                <table id="product-data-table" class="table" style="width: 100%">
                    <thead>
                        <tr>
                            <th class="not-exported"></th>
                            <th>Image</th>
                            <th>Name</th>
                            <th>Code</th>
                            <th>Brand</th>
                            <th>Category</th>
                            <th>Qty</th>
                            <th>Unit</th>
                            <th>Price</th>
                            @if($show_financials)
                            <th>Cost</th>
                            @endif
                            <th>Height</th>
                            @if($show_financials)
                            <th>Stock Worth</th>
                            @endif
                            <th class="not-exported">Action</th>
                        </tr>
                    </thead>
                </table>
            </div>
        </div>
    </div>
</section>

    <div id="importProduct" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
        class="modal fade text-left">
        <div role="document" class="modal-dialog modal-lg">
            <div class="modal-content" style="border-radius: 1.5rem; border: none; overflow: hidden;">
                {!! Form::open(['route' => 'product.import', 'method' => 'post', 'files' => true]) !!}
                <div class="modal-header" style="background: #f8fafc; padding: 1.5rem 2rem; border-bottom: 1px solid #f1f5f9;">
                    <h5 id="exampleModalLabel" class="modal-title" style="font-weight: 800; color: #1e293b;">
                        <i class="dripicons-copy" style="color: #3b82f6; margin-right: 10px;"></i> Import Product
                    </h5>
                    <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i
                                class="dripicons-cross"></i></span></button>
                </div>
                <div class="modal-body" style="padding: 2rem;">
                    <p class="italic text-muted">
                        <i class="dripicons-information" style="color: #3b82f6;"></i> <small>The field labels marked with * are required input fields.</small>
                    </p>
                    <div class="alert alert-info" style="border-radius: 1rem; border: none; background: rgba(59, 130, 246, 0.05); color: #1e40af; padding: 1rem 1.5rem;">
                        <p class="mb-2"><strong>Required Column Order:</strong> (image, name*, code*, type*, brand, category*, unit_code*, cost*, price*, product_details, variant_name, item_code, additional_price)</p>
                        <p class="mb-0"><small>Images must be stored in <code>public/images/product</code> directory. Image name must match product name.</small></p>
                    </div>
                    
                    <div class="row mt-4">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label style="font-weight: 700; color: #475569;">Upload CSV File *</label>
                                {{Form::file('file', array('class' => 'form-control', 'required', 'style' => 'border-radius: 0.75rem; padding: 10px; height: auto;'))}}
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group">
                                <label style="font-weight: 700; color: #475569;">Sample File</label>
                                <a href="sample_file/sample_products.csv" class="btn btn-block" style="background: #f1f5f9; color: #475569; font-weight: 700; border-radius: 0.75rem; padding: 12px;">
                                    <i class="dripicons-download"></i> Download Sample
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer" style="background: #f8fafc; padding: 1.5rem 2rem; border-top: 1px solid #f1f5f9;">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal" style="border-radius: 0.75rem; font-weight: 700; padding: 0.6rem 1.5rem;">Close</button>
                    {{Form::submit('Submit', ['class' => 'btn btn-primary', 'style' => 'border-radius: 0.75rem; font-weight: 700; padding: 0.6rem 2rem; background: #3b82f6; border: none; box-shadow: 0 4px 10px rgba(59, 130, 246, 0.3);'])}}
                </div>
                {!! Form::close() !!}
            </div>
        </div>
    </div>

    <div id="product-details" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
        class="modal fade text-left">
        <div role="document" class="modal-dialog modal-lg">
            <div class="modal-content" style="border-radius: 1.5rem; border: none;">
                <div class="modal-header" style="background: #f8fafc; padding: 1.5rem 2rem; border-bottom: 1px solid #f1f5f9;">
                    <h5 id="exampleModalLabel" class="modal-title" style="font-weight: 800; color: #1e293b;">{{trans('Product Details')}}</h5>
                    <div class="d-flex align-items-center">
                        <button id="print-btn" type="button" class="btn btn-outline-primary btn-sm ml-3" style="border-radius: 0.5rem; font-weight: 700;">
                            <i class="dripicons-print"></i> Print
                        </button>
                        <button type="button" id="close-btn" data-dismiss="modal" aria-label="Close" class="close ml-3"><span
                                aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                    </div>
                </div>
                <div class="modal-body" style="padding: 2rem;">
                    <div class="row">
                        <div class="col-md-5" id="slider-content"></div>
                        <div class="col-md-6 offset-1" id="product-content"></div>
                        <div class="col-md-12 mt-4" id="product-warehouse-section">
                            <h5 style="font-weight: 800; color: #1e293b; margin-bottom: 1rem;">Warehouse Quantity</h5>
                            <div class="table-responsive">
                                <table class="table product-warehouse-list" style="border-radius: 1rem; overflow: hidden; border: 1px solid #f1f5f9;">
                                    <thead style="background: #f8fafc;">
                                    </thead>
                                    <tbody>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                        <div class="col-md-12 mt-4" id="product-variant-warehouse-section">
                            <h5 style="font-weight: 800; color: #1e293b; margin-bottom: 1rem;">Warehouse Quantity of Product Variants</h5>
                            <div class="table-responsive">
                                <table class="table product-variant-warehouse-list" style="border-radius: 1rem; overflow: hidden; border: 1px solid #f1f5f9;">
                                    <thead style="background: #f8fafc;">
                                    </thead>
                                    <tbody>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>

                    <h5 id="combo-header" class="mt-4" style="font-weight: 800; color: #1e293b;"></h5>
                    <div class="table-responsive">
                        <table class="table item-list" style="border-radius: 1rem; overflow: hidden; border: 1px solid #f1f5f9;">
                            <thead style="background: #f8fafc;">
                            </thead>
                            <tbody>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>



@endsection
@push('scripts')
    <script>

        $("ul#product").siblings('a').attr('aria-expanded', 'true');
        $("ul#product").addClass("show");
        $("ul#product #product-list-menu").addClass("active");

        function confirmDelete() {
            if (confirm("Are you sure want to delete?")) {
                return true;
            }
            return false;
        }

        var warehouse = [];
        var variant = [];
        var qty = [];
        var htmltext;
        var slidertext;
        var product_id = [];
        var all_permission = <?php echo json_encode($all_permission) ?>;
        var user_verified = <?php echo json_encode(env('USER_VERIFIED')) ?>;

        $.ajaxSetup({
            headers: {
                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
            }
        });

        $("#select_all").on("change", function () {
            if ($(this).is(':checked')) {
                $("tbody input[type='checkbox']").prop('checked', true);
            }
            else {
                $("tbody input[type='checkbox']").prop('checked', false);
            }
        });

        $(document).on("click", "tr.product-link td:not(:first-child, :last-child)", function () {
            productDetails($(this).parent().data('product'), $(this).parent().data('imagedata'));
        });

        $(document).on("click", ".view", function () {
            var product = $(this).parent().parent().parent().parent().parent().data('product');
            var imagedata = $(this).parent().parent().parent().parent().parent().data('imagedata');
            productDetails(product, imagedata);
        });

        $("#print-btn").on("click", function () {
            var divToPrint = document.getElementById('product-details');
            var newWin = window.open('', 'Print-Window');
            newWin.document.open();
            newWin.document.write('<link rel="stylesheet" href="<?php echo asset('vendor/bootstrap/css/bootstrap.min.css') ?>" type="text/css"><style type="text/css">@media print {.modal-dialog { max-width: 1000px;} }</style><body onload="window.print()">' + divToPrint.innerHTML + '</body>');
            newWin.document.close();
            setTimeout(function () { newWin.close(); }, 10);
        });

        function productDetails(product, imagedata) {
            product[11] = product[11].replace(/@/g, '"');
            htmltext = slidertext = '';

            htmltext = '<p><strong>Type: </strong> ' + product[0] + '</p><p><strong>name: </strong> ' + product[1] + '</p><p><strong>Code: </strong> ' + product[2] + '</p><p><strong>Brand: </strong> ' + product[3] + '</p><p><strong>category: </strong> ' + product[4] + '</p><p><strong>Quantity: </strong> ' + product[17] + '</p><p><strong>Unit: </strong> ' + product[5] + '</p><p><strong>Price: </strong> ' + product[7] + '</p>';

            if ({{$show_financials ? 'true' : 'false'}}) {
                var stock_worth = (parseFloat(product[17]) * parseFloat(product[6])).toFixed(2);
                htmltext += '<p><strong>Cost: </strong> ' + product[6] + '</p><p><strong>Stock Worth (Cost): </strong> ' + stock_worth + '</p>';
            }

            htmltext += '<p><strong>Tax: </strong> ' + product[8] + '</p><p><strong>Tax Method : </strong> ' + product[9] + '</p><p><strong>Alert Quantity : </strong> ' + product[10] + '</p><p><strong>Product Height : </strong> ' + product[19] + '</p><p><strong>Product Details: </strong></p> ' + product[11];

            if (product[18]) {
                var product_image = product[18].split(",");
                if (product_image.length > 1) {
                    slidertext = '<div id="product-img-slider" class="carousel slide" data-ride="carousel"><div class="carousel-inner">';
                    for (var i = 0; i < product_image.length; i++) {
                        if (!i)
                            slidertext += '<div class="carousel-item active"><img src="images/product/' + product_image[i] + '" style="max-width: 300px; max-height: 300px; width: auto; height: auto; display: block; margin: 0 auto;"></div>';
                        else
                            slidertext += '<div class="carousel-item"><img src="images/product/' + product_image[i] + '" style="max-width: 300px; max-height: 300px; width: auto; height: auto; display: block; margin: 0 auto;"></div>';
                    }
                    slidertext += '</div><a class="carousel-control-prev" href="#product-img-slider" data-slide="prev"><span class="carousel-control-prev-icon" aria-hidden="true"></span><span class="sr-only">Previous</span></a><a class="carousel-control-next" href="#product-img-slider" data-slide="next"><span class="carousel-control-next-icon" aria-hidden="true"></span><span class="sr-only">Next</span></a></div>';
                }
                else {
                    slidertext = '<img src="images/product/' + product[18] + '" style="max-width: 300px; max-height: 300px; width: auto; height: auto; display: block; margin: 0 auto;">';
                }
            }

            $("#combo-header").text('');
            $("table.item-list thead").remove();
            $("table.item-list tbody").remove();
            $("table.product-warehouse-list thead").remove();
            $("table.product-warehouse-list tbody").remove();
            $(".product-variant-warehouse-list thead").remove();
            $(".product-variant-warehouse-list tbody").remove();
            $("#product-warehouse-section").addClass('d-none');
            $("#product-variant-warehouse-section").addClass('d-none');
            if (product[0] == 'combo') {
                $("#combo-header").text('Combo Products');
                product_list = product[13].split(",");
                variant_list = product[14].split(",");
                qty_list = product[15].split(",");
                price_list = product[16].split(",");
                $(".item-list thead").remove();
                $(".item-list tbody").remove();
                var newHead = $("<thead>");
                var newBody = $("<tbody>");
                var newRow = $("<tr>");
                newRow.append('<th>product</th><th>Quantity</th><th>Price</th>');
                newHead.append(newRow);

                $(product_list).each(function (i) {
                    if (!variant_list[i])
                        variant_list[i] = 0;
                    $.get('products/getdata/' + product_list[i] + '/' + variant_list[i], function (data) {
                        var newRow = $("<tr>");
                        var cols = '';
                        cols += '<td>' + data['name'] + ' [' + data['code'] + ']</td>';
                        cols += '<td>' + qty_list[i] + '</td>';
                        cols += '<td>' + price_list[i] + '</td>';

                        newRow.append(cols);
                        newBody.append(newRow);
                    });
                });

                $("table.item-list").append(newHead);
                $("table.item-list").append(newBody);
            }
            else if (product[0] == 'standard') {
                $.get('products/product_warehouse/' + product[12], function (data) {
                    if (data.product_warehouse[0].length != 0) {
                        warehouse = data.product_warehouse[0];
                        qty = data.product_warehouse[1];
                        batch = data.product_warehouse[2];
                        expired_date = data.product_warehouse[3];
                        imei_numbers = data.product_warehouse[4];
                        var newHead = $("<thead>");
                        var newBody = $("<tbody>");
                        var newRow = $("<tr>");
                        newRow.append('<th>Warehouse</th><th>Batch No</th><th>Expired Date</th><th>Quantity</th><th>IMEI or Serial Numbers</th>');
                        newHead.append(newRow);
                        $.each(warehouse, function (index) {
                            var newRow = $("<tr>");
                            var cols = '';
                            cols += '<td>' + warehouse[index] + '</td>';
                            cols += '<td>' + batch[index] + '</td>';
                            cols += '<td>' + expired_date[index] + '</td>';
                            cols += '<td>' + qty[index] + '</td>';
                            cols += '<td>' + imei_numbers[index] + '</td>';

                            newRow.append(cols);
                            newBody.append(newRow);
                            $("table.product-warehouse-list").append(newHead);
                            $("table.product-warehouse-list").append(newBody);
                        });
                        $("#product-warehouse-section").removeClass('d-none');
                    }
                    if (data.product_variant_warehouse[0].length != 0) {
                        warehouse = data.product_variant_warehouse[0];
                        variant = data.product_variant_warehouse[1];
                        qty = data.product_variant_warehouse[2];
                        var newHead = $("<thead>");
                        var newBody = $("<tbody>");
                        var newRow = $("<tr>");
                        newRow.append('<th>Warehouse</th><th>Variant</th><th>Quantity</th>');
                        newHead.append(newRow);
                        $.each(warehouse, function (index) {
                            var newRow = $("<tr>");
                            var cols = '';
                            cols += '<td>' + warehouse[index] + '</td>';
                            cols += '<td>' + variant[index] + '</td>';
                            cols += '<td>' + qty[index] + '</td>';

                            newRow.append(cols);
                            newBody.append(newRow);
                            $("table.product-variant-warehouse-list").append(newHead);
                            $("table.product-variant-warehouse-list").append(newBody);
                        });
                        $("#product-variant-warehouse-section").removeClass('d-none');
                    }
                });
            }

            $('#product-content').html(htmltext);
            $('#slider-content').html(slidertext);
            $('#product-details').modal('show');
            $('#product-img-slider').carousel(0);
        }

        $(document).ready(function () {
            var table = $('#product-data-table').DataTable({
                responsive: true,
                fixedHeader: {
                    header: true,
                    footer: true
                },
                "processing": true,
                "serverSide": true,
                "ajax": {
                    url: "{{ url('products/product-data') }}",
                    data: {
                        all_permission: all_permission
                    },
                    dataType: "json",
                    type: "post"
                },
                "createdRow": function (row, data, dataIndex) {
                    $(row).addClass('product-link');
                    $(row).attr('data-product', data['product']);
                    $(row).attr('data-imagedata', data['imagedata']);
                },
                "columns": [
                    { "data": "key" },
                    { "data": "image" },
                    { "data": "name" },
                    { "data": "code" },
                    { "data": "brand" },
                    { "data": "category" },
                    { "data": "qty" },
                    { "data": "unit" },
                    { "data": "price" },
                    @if($show_financials)
                    { "data": "cost" },
                    @endif
                    { "data": "product_height" },
                    @if($show_financials)
                    { "data": "stock_worth" },
                    @endif
                    { "data": "options" },
                ],
                'language': {
                    /*'searchPlaceholder': "Type Product Name or Code...",*/
                    'lengthMenu': '_MENU_ records per page',
                    "info": '<small>Showing _START_ - _END_ (_TOTAL_)</small>',
                    "search": 'Search',
                    'paginate': {
                        'previous': '<i class="dripicons-chevron-left"></i>',
                        'next': '<i class="dripicons-chevron-right"></i>'
                    }
                },
                order: [['2', 'asc']],
                'columnDefs': [
                    {
                        "orderable": false,
                        @if($show_financials)
                        'targets': [0, 1, 10, 11, 12]
                        @else
                        'targets': [0, 1, 9, 10]
                        @endif
                    },
                    {
                        'render': function (data, type, row, meta) {
                            if (type === 'display') {
                                data = '<div class="checkbox"><input type="checkbox" class="dt-checkboxes"><label></label></div>';
                            }

                            return data;
                        },
                        'checkboxes': {
                            'selectRow': true,
                            'selectAllRender': '<div class="checkbox"><input type="checkbox" class="dt-checkboxes"><label></label></div>'
                        },
                        'targets': [0]
                    }
                ],
                'select': { style: 'multi', selector: 'td:first-child' },
                'lengthMenu': [[10, 25, 50, -1], [10, 25, 50, "All"]],
                dom: '<"row"lfB>rtip',
                buttons: [
                    {
                        extend: 'pdf',
                        text: '<i title="export to pdf" class="fa fa-file-pdf-o"></i>',
                        exportOptions: {
                            columns: ':visible:not(.not-exported)',
                            rows: ':visible',
                            stripHtml: false
                        },
                        customize: function (doc) {
                            for (var i = 1; i < doc.content[1].table.body.length; i++) {
                                if (doc.content[1].table.body[i][0].text.indexOf('<img src=') !== -1) {
                                    var imagehtml = doc.content[1].table.body[i][0].text;
                                    var regex = /<img.*?src=['"](.*?)['"]/;
                                    var src = regex.exec(imagehtml)[1];
                                    var tempImage = new Image();
                                    tempImage.src = src;
                                    var canvas = document.createElement("canvas");
                                    canvas.width = tempImage.width;
                                    canvas.height = tempImage.height;
                                    var ctx = canvas.getContext("2d");
                                    ctx.drawImage(tempImage, 0, 0);
                                    var imagedata = canvas.toDataURL("image/png");
                                    delete doc.content[1].table.body[i][0].text;
                                    doc.content[1].table.body[i][0].image = imagedata;
                                    doc.content[1].table.body[i][0].fit = [30, 30];
                                }
                            }
                        },
                    },
                    {
                        extend: 'csv',
                        text: '<i title="export to csv" class="fa fa-file-text-o"></i>',
                        exportOptions: {
                            columns: ':visible:not(.not-exported)',
                            rows: ':visible',
                            format: {
                                body: function (data, row, column, node) {
                                    if (column === 0 && (data.indexOf('<img src=') !== -1)) {
                                        var regex = /<img.*?src=['"](.*?)['"]/;
                                        data = regex.exec(data)[1];
                                    }
                                    return data;
                                }
                            }
                        }
                    },
                    {
                        extend: 'print',
                        text: '<i title="print" class="fa fa-print"></i>',
                        exportOptions: {
                            columns: ':visible:not(.not-exported)',
                            rows: ':visible',
                            stripHtml: false
                        }
                    },
                    {
                        text: '<i title="delete" class="dripicons-cross"></i>',
                        className: 'buttons-delete',
                        action: function (e, dt, node, config) {
                            if (user_verified == '1') {
                                product_id.length = 0;
                                $(':checkbox:checked').each(function (i) {
                                    if (i) {
                                        var product_data = $(this).closest('tr').data('product');
                                        product_id[i - 1] = product_data[12];
                                    }
                                });
                                if (product_id.length && confirmDelete()) {
                                    $.ajax({
                                        type: 'POST',
                                        url: 'products/deletebyselection',
                                        data: {
                                            productIdArray: product_id
                                        },
                                        success: function (data) {
                                            //dt.rows({ page: 'current', selected: true }).deselect();
                                            dt.rows({ page: 'current', selected: true }).remove().draw(false);
                                        }
                                    });
                                }
                                else if (!product_id.length)
                                    alert('No product is selected!');
                            }
                            else
                                alert('This feature is disable for demo!');
                        }
                    },
                    {
                        extend: 'colvis',
                        text: '<i title="column visibility" class="fa fa-eye"></i>',
                        columns: ':gt(0)'
                    },
                ],
            });

        });

        if (all_permission.indexOf("products-delete") == -1)
            $('.buttons-delete').addClass('d-none');

        $('select').selectpicker();

    </script>
@endpush