@extends('layout.main') @section('content')
@if(session()->has('message'))
    <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
            aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('message') }}</div>
@endif
@if(session()->has('not_permitted'))
    <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
            aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif
<style>
    .card {
        border-radius: 16px;
        border: none;
        box-shadow: 0 1px 3px rgba(0,0,0,0.12), 0 1px 2px rgba(0,0,0,0.24);
        margin-top: 2rem;
    }
    .card-header {
        background: transparent;
        border-bottom: 1px solid #f1f5f9;
        padding: 1.5rem;
    }
    .card-header h4 {
        margin: 0;
        font-weight: 700;
        color: #1e293b;
    }

    .form-control {
        border-radius: 10px;
        border: 1px solid #e2e8f0;
        padding: 0.75rem 1rem;
        transition: all 0.2s;
    }
    .form-control:focus {
        border-color: #4f46e5;
        box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
    }

    .table thead th {
        background: #f8fafc;
        color: #64748b;
        font-weight: 600;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.05em;
        padding: 1rem;
    }
    .table tbody td {
        padding: 1.25rem 1rem;
        vertical-align: middle;
        border-bottom: 1px solid #f1f5f9;
    }

    .btn-success {
        background: #10b981;
        border: none;
        padding: 0.75rem 2rem;
        font-weight: 600;
        border-radius: 10px;
        box-shadow: 0 4px 6px -1px rgba(16, 185, 129, 0.4);
    }
    .btn-primary {
        background: #4f46e5;
        border: none;
        padding: 0.75rem 2rem;
        font-weight: 600;
        border-radius: 10px;
        box-shadow: 0 4px 6px -1px rgba(79, 70, 229, 0.4);
    }
    .btn-danger {
        background: #ef4444;
        border: none;
        padding: 0.75rem 2rem;
        font-weight: 600;
        border-radius: 10px;
        box-shadow: 0 4px 6px -1px rgba(239, 68, 68, 0.4);
        color: white !important;
    }
    .btn-danger:hover {
        background: #dc2626;
        color: white !important;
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
    
    .badge-soft {
        padding: 0.4rem 0.8rem;
        border-radius: 6px;
        font-weight: 600;
        font-size: 0.85rem;
    }
    .badge-soft-indigo {
        background: #eef2ff;
        color: #4f46e5;
    }
</style>

<div class="side-navbar-wrapper">
    <section>
        <div class="container-fluid">
            <div class="card">
                <div class="card-header">
                    <h4><i class="dripicons-cart mr-2"></i> Catalog Selection Cart</h4>
                </div>
                <div class="card-body">
                    {!! Form::open(['route' => 'catalog.store', 'method' => 'post']) !!}
                    <div class="row mb-4">
                        <div class="col-md-5">
                            <div class="form-group">
                                <label class="font-weight-bold text-dark">Catalog Name *</label>
                                <input type="text" name="name" required class="form-control"
                                    placeholder="Enter a descriptive name for this catalog">
                            </div>
                        </div>
                    </div>

                    <div class="table-responsive">
                        <table id="cart-table" class="table">
                            <thead>
                                <tr>
                                    <th class="not-exported"></th>
                                    <th>Image</th>
                                    <th>Product Name</th>
                                    <th>Code</th>
                                    <th>Category</th>
                                    <th width="150">Catalog Price</th>
                                    <th class="not-exported text-right">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($lims_cart_items as $key => $cart_item)
                                    <tr data-id="{{$cart_item->id}}">
                                        <td>{{$key}}</td>
                                        <td>
                                            <div class="d-flex flex-column align-items-center">
                                                @php
                                                    $images = explode(',', $cart_item->product->image);
                                                    $first_image = trim($images[0] ?? '');
                                                    if (empty($first_image) || $first_image === 'z3.jpg') {
                                                        $first_image = 'zummXD2dvAtI.png';
                                                    }
                                                    $img = 'images/product/' . $first_image;
                                                    $rotation = $cart_item->rotation ?? 0;
                                                @endphp
                                                <div style="width: 60px; height: 60px; display: flex; align-items: center; justify-content: center; overflow: visible;">
                                                    <img src="{{url($img)}}" id="img-{{$cart_item->id}}" class="product-img" style="transform: rotate({{$rotation}}deg); transition: transform 0.2s;">
                                                </div>
                                                <button type="button" class="btn btn-link btn-sm text-secondary p-0 mt-2 rotate-image-btn" data-id="{{$cart_item->id}}" data-rotation="{{$rotation}}" style="font-size: 1.1rem;" title="Rotate image">
                                                    <i class="dripicons-clockwise"></i>
                                                </button>
                                            </div>
                                        </td>
                                        <td class="font-weight-bold text-dark">{{ $cart_item->product->name }}</td>
                                        <td><span class="badge badge-light px-2 py-1">{{ $cart_item->product->code }}</span></td>
                                        <td><span class="badge-soft badge-soft-indigo">{{ $cart_item->product->category->name ?? 'N/A' }}</span></td>
                                        <td>
                                            <div class="input-group">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text bg-white border-right-0">₹</span>
                                                </div>
                                                <input type="number" step="any" class="form-control edit-mrp border-left-0"
                                                    data-id="{{$cart_item->id}}" value="{{ $cart_item->mrp }}">
                                            </div>
                                        </td>
                                        <td class="text-right">
                                            <a href="{{route('catalog.remove_cart', $cart_item->id)}}"
                                                class="btn btn-link text-danger p-0" style="font-size:1.25rem;" onclick="return confirm('Are you sure?')">
                                                <i class="dripicons-trash"></i>
                                            </a>
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>

                    <div class="mt-5 d-flex justify-content-between">
                        <div>
                            <a href="{{route('catalog.generate_temp_pdf')}}" id="generate-pdf" class="btn btn-primary mr-2">
                                <i class="dripicons-document mr-1"></i> Preview PDF
                            </a>
                            <a href="{{route('catalog.empty_cart')}}" class="btn btn-danger" onclick="return confirm('Are you sure you want to empty the cart?')">
                                <i class="dripicons-trash mr-1"></i> Empty Cart
                            </a>
                        </div>
                        <button type="submit" class="btn btn-success px-5">
                            <i class="dripicons-checkmark mr-1"></i> Finalize & Save Catalog
                        </button>
                    </div>
                    {!! Form::close() !!}
                </div>
            </div>
        </div>
    </section>
</div>

@endsection

@push('scripts')
    <script type="text/javascript">
        $('.edit-mrp').on('change', function () {
            var id = $(this).data('id');
            var mrp = $(this).val();

            $.ajax({
                url: "{{route('catalog.update_cart_mrp')}}",
                type: "POST",
                data: {
                    _token: "{{csrf_token()}}",
                    id: id,
                    mrp: mrp
                },
                success: function (response) {
                    // Done
                }
            });
        });

        $('.rotate-image-btn').on('click', function () {
            var btn = $(this);
            var id = btn.data('id');
            var current_rotation = parseInt(btn.data('rotation')) || 0;
            var new_rotation = (current_rotation + 90) % 360;

            // Apply rotation to the image element
            $('#img-' + id).css('transform', 'rotate(' + new_rotation + 'deg)');
            btn.data('rotation', new_rotation);

            $.ajax({
                url: "{{route('catalog.update_cart_rotation')}}",
                type: "POST",
                data: {
                    _token: "{{csrf_token()}}",
                    id: id,
                    rotation: new_rotation
                },
                success: function (response) {
                    // Done
                }
            });
        });

        $('#cart-table').DataTable({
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
                    'targets': [0, 1, 6]
                }
            ],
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
    </script>
@endpush