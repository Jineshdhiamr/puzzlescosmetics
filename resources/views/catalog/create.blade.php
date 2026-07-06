@extends('layout.main') @section('content')
    <style>
        .filter-buttons {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }

        .filter-btn {
            padding: 8px 20px;
            border-radius: 20px;
            border: 1px solid #ddd;
            background: #fff;
            cursor: pointer;
            transition: 0.3s;
        }

        .filter-btn.active {
            background: #007bff;
            color: #fff;
            border-color: #007bff;
        }

        .filter-content {
            display: none;
            padding: 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            margin-bottom: 20px;
            background: #f9f9f9;
        }

        .filter-content.show {
            display: block;
        }
    </style>


<style>
    .card {
        border-radius: 24px;
        border: none;
        box-shadow: 0 10px 40px rgba(0,0,0,0.04);
        margin-top: 1.5rem;
    }
    .card-header {
        background: transparent;
        border-bottom: 1px solid #f1f5f9;
        padding: 2rem;
    }
    .card-header h4 {
        margin: 0;
        font-weight: 800;
        color: #1e293b;
        letter-spacing: -0.025em;
        font-size: 1.5rem;
    }

    .filter-label {
        font-weight: 700;
        color: #64748b;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.05em;
        margin-bottom: 1.25rem;
        display: block;
    }

    .filter-buttons {
        display: flex;
        gap: 12px;
        margin-bottom: 30px;
        flex-wrap: wrap;
    }

    .filter-btn {
        padding: 12px 24px;
        border-radius: 14px;
        border: 2px solid #f1f5f9;
        background: white;
        cursor: pointer;
        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        font-weight: 700;
        color: #64748b;
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 0.9rem;
    }

    .filter-btn:hover {
        border-color: #4f46e5;
        color: #4f46e5;
        background: #f5f3ff;
        transform: translateY(-2px);
    }

    .filter-btn.active {
        background: #4f46e5;
        color: #fff;
        border-color: #4f46e5;
        box-shadow: 0 10px 15px -3px rgba(79, 70, 229, 0.3);
    }

    .filter-content {
        display: none;
        padding: 2.5rem;
        border: 2px solid #f1f5f9;
        border-radius: 20px;
        margin-bottom: 30px;
        background: #fcfdfe;
        animation: slideDown 0.4s cubic-bezier(0.16, 1, 0.3, 1);
    }

    @keyframes slideDown {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .filter-content.show {
        display: block;
    }

    .form-group label {
        font-weight: 700;
        color: #475569;
        margin-bottom: 0.75rem;
        font-size: 0.9rem;
    }
    .form-control {
        border-radius: 12px;
        border: 1.5px solid #e2e8f0;
        padding: 0.75rem 1rem;
        height: auto;
    }

    .btn-primary {
        background: #4f46e5;
        border: none;
        padding: 1rem 2.5rem;
        font-weight: 700;
        border-radius: 14px;
        box-shadow: 0 10px 15px -3px rgba(79, 70, 229, 0.3);
        transition: all 0.3s;
    }
    .btn-primary:hover {
        background: #4338ca;
        transform: translateY(-2px);
    }

    .btn-warning {
        background: #f59e0b;
        border: none;
        padding: 1rem 2.5rem;
        font-weight: 700;
        border-radius: 14px;
        box-shadow: 0 10px 15px -3px rgba(245, 158, 11, 0.3);
        color: white;
    }

    .btn-success {
        background: #10b981;
        border: none;
        padding: 0.75rem 1.75rem;
        font-weight: 700;
        border-radius: 12px;
        box-shadow: 0 10px 15px -3px rgba(16, 185, 129, 0.3);
    }

    .table thead th {
        background: #f8fafc;
        color: #64748b;
        font-weight: 700;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.05em;
        border: none;
        padding: 1.25rem 1rem;
    }
    .table tbody td {
        padding: 1.5rem 1rem;
        vertical-align: middle;
        border-bottom: 1px solid #f1f5f9;
        color: #1e293b;
    }

    .product-img {
        width: 60px !important;
        height: 60px !important;
        object-fit: contain;
        background-color: #f8fafc;
        border: 1px solid #e2e8f0;
        border-radius: 8px;
        box-shadow: 0 2px 4px rgba(0,0,0,0.05);
    }
</style>

<div class="side-navbar-wrapper">
    <section>
        <div class="container-fluid">
            <div class="card mt-4">
                <div class="card-header">
                    <h4><i class="dripicons-plus mr-2 text-indigo"></i> Build Your Catalog</h4>
                </div>
                <div class="card-body p-4 p-md-5">
                    <span class="filter-label">Advanced Selection Filters</span>
                    <div class="filter-buttons">
                        <button type="button" class="filter-btn" data-target="name-filter"><i class="dripicons-search"></i> Name / Code</button>
                        <button type="button" class="filter-btn" data-target="mrp-filter"><i class="dripicons-tags"></i> Price Range</button>
                        <button type="button" class="filter-btn" data-target="size-filter"><i class="dripicons-expand"></i> Size Category</button>
                        <button type="button" class="filter-btn" data-target="material-filter"><i class="dripicons-view-apps"></i> Material Type</button>
                        <button type="button" class="filter-btn" data-target="category-filter"><i class="dripicons-checklist"></i> Department</button>
                        <button type="button" class="filter-btn" data-target="qty-filter"><i class="dripicons-stack"></i> Availability</button>
                    </div>

                    <div id="name-filter" class="filter-content">
                        <div class="row">
                            <div class="col-md-12">
                                <div class="form-group">
                                    <label>Product Name or Code</label>
                                    <input type="text" name="name_or_code" id="name_or_code" class="form-control" placeholder="Type product name or code...">
                                </div>
                            </div>
                        </div>
                    </div>

                    <div id="mrp-filter" class="filter-content">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Minimum Price (₹)</label>
                                    <input type="number" name="min_price" id="min_price" class="form-control" placeholder="0">
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Maximum Price (₹)</label>
                                    <input type="number" name="max_price" id="max_price" class="form-control" placeholder="100000">
                                </div>
                            </div>
                        </div>
                    </div>

                    <div id="size-filter" class="filter-content">
                        <div class="row">
                            <div class="col-md-12">
                                <div class="form-group">
                                    <label>Specific Sizes / Variants</label>
                                    <input type="text" name="size" id="size" class="form-control" placeholder="e.g. XL, 42, 10, Small">
                                </div>
                            </div>
                        </div>
                    </div>

                    <div id="material-filter" class="filter-content">
                        <div class="row">
                            <div class="col-md-12">
                                <div class="form-group">
                                    <label>Filter by Materials</label>
                                    <select name="material_ids[]" id="material_ids" class="selectpicker form-control" multiple data-live-search="true" title="Select multiple materials...">
                                        @foreach($lims_material_list as $material)
                                            <option value="{{$material->id}}">{{$material->name}}</option>
                                        @endforeach
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div id="category-filter" class="filter-content">
                        <div class="row">
                            <div class="col-md-12">
                                <div class="form-group">
                                    <label>Filter by Categories</label>
                                    <select name="category_ids[]" id="category_ids" class="selectpicker form-control" multiple data-live-search="true" title="Select multiple categories...">
                                        @foreach($lims_category_list as $category)
                                            <option value="{{$category->id}}">{{$category->name}}</option>
                                        @endforeach
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div id="qty-filter" class="filter-content">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Min In-Stock</label>
                                    <input type="number" name="min_qty" id="min_qty" class="form-control" placeholder="0">
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Max In-Stock</label>
                                    <input type="number" name="max_qty" id="max_qty" class="form-control" placeholder="10000">
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="mt-5 d-flex justify-content-between align-items-center border-top pt-4">
                        <button type="button" id="submit-filter" class="btn btn-primary shadow-lg px-5">
                            <i class="dripicons-search mr-2"></i> Search Inventory
                        </button>
                        <a href="{{route('catalog.cart')}}" class="btn btn-warning shadow-lg">
                            <i class="dripicons-cart mr-2"></i> View Collection Cart
                        </a>
                    </div>
                </div>
            </div>

            <div class="card mt-5 mb-5">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h5 class="mb-0 font-weight-bold text-dark">Available Products Selection</h5>
                    <button type="button" id="add-to-cart" class="btn btn-success shadow-sm" style="display:none;">
                        <i class="dripicons-plus mr-2"></i> Add Selected to Cart
                    </button>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table id="product-result-table" class="table table-hover mb-0">
                            <thead>
                                <tr>
                                    <th class="not-exported" width="40"></th>
                                    <th width="100">Image</th>
                                    <th>Product Name</th>
                                    <th>Item Code</th>
                                    <th>Category</th>
                                    <th class="text-right">Unit Price</th>
                                </tr>
                            </thead>
                            <tbody>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </section>
</div>

@endsection

@push('scripts')
    <script type="text/javascript">
        var table;

        $('.filter-btn').on('click', function () {
            var target = $(this).data('target');
            $('.filter-content').not('#' + target).removeClass('show');
            $('.filter-btn').not(this).removeClass('active');
            $('#' + target).toggleClass('show');
            $(this).toggleClass('active');
        });

        $('#name_or_code').on('keypress', function (e) {
            if (e.which === 13) {
                e.preventDefault();
                $('#submit-filter').click();
            }
        });

        var products_data = [];

        $('#submit-filter').on('click', function () {
            var min_price = $('#min_price').val();
            var max_price = $('#max_price').val();
            var category_ids = $('#category_ids').val();
            var material_ids = $('#material_ids').val();
            var min_qty = $('#min_qty').val();
            var max_qty = $('#max_qty').val();
            var name_or_code = $('#name_or_code').val();

            $.ajax({
                url: "{{route('catalog.filter')}}",
                type: "GET",
                data: {
                    min_price: min_price,
                    max_price: max_price,
                    category_ids: category_ids,
                    material_ids: material_ids,
                    min_qty: min_qty,
                    max_qty: max_qty,
                    name_or_code: name_or_code
                },
                success: function (data) {
                    products_data = data;
                    table.clear();
                    $.each(data, function (index, product) {
                        var first_image = '';
                        if (product.image) {
                            var images = product.image.split(',');
                            if (images.length > 0 && images[0].trim() !== '') {
                                first_image = images[0].trim();
                            }
                        }
                        if (first_image === '' || first_image === 'z3.jpg') {
                            first_image = 'zummXD2dvAtI.png';
                        }
                        var img = '{{url("images/product")}}' + '/' + first_image;
                        
                        var imgHtml = '<img src="' + img + '" height="60" width="60" class="product-img">';
                        var codeHtml = '<span class="badge badge-light px-2 py-1">' + product.code + '</span>';
                        var categoryHtml = '<span class="badge-soft badge-soft-indigo">' + (product.category ? product.category.name : 'N/A') + '</span>';
                        var priceHtml = '₹ ' + product.price;

                        var rowNode = table.row.add([
                            product.id,
                            imgHtml,
                            product.name,
                            codeHtml,
                            categoryHtml,
                            priceHtml
                        ]).node();

                        $(rowNode).attr('data-id', product.id);
                        $(rowNode).find('td:eq(2)').addClass('font-weight-bold text-dark');
                        $(rowNode).find('td:eq(5)').addClass('font-weight-bold text-right');
                    });
                    table.draw();
                    table.rows().select();

                    if (data.length > 0) {
                        $('#add-to-cart').show();
                    } else {
                        $('#add-to-cart').hide();
                    }
                }
            });
        });

        $('#add-to-cart').on('click', function () {
            var product_ids = [];
            var rows_selected = table.column(0).checkboxes.selected();
            $.each(rows_selected, function (index, rowId) {
                product_ids.push(rowId);
            });

            if (product_ids.length == 0) {
                alert('Please select at least one product');
                return;
            }

            $.ajax({
                url: "{{route('catalog.add_to_cart')}}",
                type: "POST",
                data: {
                    _token: "{{csrf_token()}}",
                    product_ids: product_ids
                },
                success: function (response) {
                    alert(response.message);
                }
            });
        });

        table = $('#product-result-table').DataTable({
            "order": [],
            'language': {
                'lengthMenu': '_MENU_ records per page',
                "info": '<small>Showing _START_ - _END_ (_TOTAL_)</small>',
                "search": 'Search',
                'paginate': {
                    'previous': '<i class="dripicons-chevron-left"></i>',
                    'next': '<i class="dripicons-chevron-right"></i>'
                }
            },
            'columnDefs': [
                {
                    "orderable": false,
                    'targets': [0, 1]
                },
                {
                    'render': function (data, type, row, meta) {
                        if (type === 'display') {
                            data = '<div class="checkbox"><input type="checkbox" class="dt-checkboxes" value="' + data + '"><label></label></div>';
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
                        columns: ':visible:Not(.not-exported)',
                        rows: ':visible'
                    },
                },
                {
                    extend: 'csv',
                    text: '<i title="export to csv" class="fa fa-file-text-o"></i>',
                    exportOptions: {
                        columns: ':visible:Not(.not-exported)',
                        rows: ':visible'
                    },
                },
                {
                    extend: 'print',
                    text: '<i title="print" class="fa fa-print"></i>',
                    exportOptions: {
                        columns: ':visible:Not(.not-exported)',
                        rows: ':visible'
                    },
                },
                {
                    extend: 'colvis',
                    text: '<i title="column visibility" class="fa fa-eye"></i>',
                    columns: ':gt(0)'
                },
            ],
        });

        // Trigger search on page load to populate Available Products Selection list automatically
        $('#submit-filter').trigger('click');
    </script>
@endpush