@extends('layout.main')
@section('content')
@if(session()->has('message'))
  <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('message') }}</div>
@endif
@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif


<style>
    .card {
        border-radius: 20px;
        border: none;
        box-shadow: 0 10px 30px rgba(0,0,0,0.05);
        margin-top: 1.5rem;
        background: #fff;
    }
    .card-header {
        background: transparent;
        border-bottom: 1px solid #f1f5f9;
        padding: 1.75rem 2rem;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    .card-header h4 {
        margin: 0;
        font-weight: 800;
        color: #1e293b;
        font-size: 1.25rem;
        letter-spacing: -0.025em;
    }

    .btn-info {
        background: #4f46e5;
        border: none;
        padding: 0.75rem 1.5rem;
        font-weight: 700;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(79, 70, 229, 0.2);
        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        color: white;
    }
    .btn-info:hover {
        background: #4338ca;
        transform: translateY(-2px);
        box-shadow: 0 8px 20px rgba(79, 70, 229, 0.3);
        color: white;
    }

    #adjustment-table {
        width: 100% !important;
        border-collapse: separate;
        border-spacing: 0;
    }
    #adjustment-table thead th {
        background: #f8fafc;
        color: #475569;
        font-weight: 700;
        text-transform: uppercase;
        font-size: 0.7rem;
        letter-spacing: 0.1em;
        border: none;
        padding: 1.25rem 1rem;
        border-bottom: 2px solid #f1f5f9;
    }
    #adjustment-table tbody td {
        padding: 1.25rem 1rem;
        vertical-align: middle;
        border-bottom: 1px solid #f8fafc;
        color: #334155;
        font-size: 0.9rem;
    }
    #adjustment-table tbody tr:hover {
        background-color: #fcfdfe;
    }
    
    .badge-soft {
        padding: 0.5rem 0.85rem;
        border-radius: 10px;
        font-weight: 700;
        font-size: 0.75rem;
        letter-spacing: 0.025em;
        display: inline-flex;
        align-items: center;
    }
    .badge-soft-indigo {
        background: #eef2ff;
        color: #4338ca;
    }
    
    .reference-text {
        color: #1e293b;
        font-weight: 700;
        font-family: 'JetBrains Mono', monospace;
    }
    
    .product-list-item {
        margin-bottom: 0.25rem;
        display: block;
    }
    .product-name {
        color: #1e293b;
        font-weight: 600;
    }
    .product-code-tag {
        color: #94a3b8;
        font-size: 0.75rem;
    }

    .action-dropdown .btn {
        background: #f1f5f9;
        border: none;
        color: #475569;
        font-weight: 600;
        border-radius: 8px;
        padding: 0.5rem 1rem;
    }
    .action-dropdown .btn:hover {
        background: #e2e8f0;
    }
</style>

<div class="side-navbar-wrapper">
    <section>
        <div class="container-fluid">
            <div class="card">
                <div class="card-header">
                    <h4><i class="dripicons-list mr-2"></i> Quantity Adjustments</h4>
                    <a href="{{route('qty_adjustment.create')}}" class="btn btn-info shadow-sm"><i class="dripicons-plus mr-1"></i> Add Adjustment</a>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table id="adjustment-table" class="table">
                            <thead>
                                <tr>
                                    <th class="not-exported"></th>
                                    <th>Date</th>
                                    <th>Reference</th>
                                    <th>Warehouse</th>
                                    <th>Products Affected</th>
                                    <th>Note</th>
                                    <th class="not-exported text-right">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($lims_adjustment_all as $key=>$adjustment)
                                <tr data-id="{{$adjustment->id}}">
                                    <td>{{$key}}</td>
                                    <td>
                                        <div class="font-weight-bold text-dark">{{ date('d-M-Y', strtotime($adjustment->created_at->toDateString())) }}</div>
                                        <div class="text-muted x-small uppercase font-weight-bold">{{ $adjustment->created_at->toTimeString() }}</div>
                                    </td>
                                    <td><span class="reference-text">{{ $adjustment->reference_no }}</span></td>
                                    <?php $warehouse = DB::table('warehouses')->find($adjustment->warehouse_id) ?>
                                    <td><span class="badge-soft badge-soft-indigo"><i class="dripicons-location mr-1"></i> {{ $warehouse->name }}</span></td>
                                    <td>
                                    <?php
                                        $product_adjustment_data = DB::table('product_adjustments')->where('adjustment_id', $adjustment->id)->get();
                                        foreach ($product_adjustment_data as $key => $product_adjustment) {
                                            if($product_adjustment->variant_id) {
                                                $product = DB::table('products')
                                                        ->join('product_variants', 'products.id', '=', 'product_variants.product_id')
                                                        ->select('products.name','product_variants.item_code as code')
                                                        ->where([
                                                            ['product_id', $product_adjustment->product_id],
                                                            ['variant_id', $product_adjustment->variant_id]
                                                        ])->first();
                                            }
                                            else {
                                                $product = DB::table('products')->select('name','code')->find($product_adjustment->product_id);
                                            }

                                            echo '<div class="product-list-item">';
                                            echo '<span class="product-name">'.$product->name.'</span> <span class="product-code-tag">('.$product->code.')</span>';
                                            echo '</div>';
                                         }
                                    ?>
                                    </td>
                                    <td><span class="text-muted italic small">{{$adjustment->note ?: '---'}}</span></td>
                                    <td class="text-right">
                                        <div class="btn-group action-dropdown">
                                            <button type="button" class="btn btn-sm dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                                Options <i class="fa fa-angle-down ml-1"></i>
                                            </button>
                                            <ul class="dropdown-menu edit-options dropdown-menu-right border-0 shadow-lg p-2" user="menu">
                                                <li>
                                                    <a href="{{ route('qty_adjustment.edit', $adjustment->id) }}" class="btn btn-link text-dark text-left w-100 py-2"><i class="dripicons-document-edit mr-2"></i> Edit</a>
                                                </li>
                                                <div class="dropdown-divider"></div>
                                                {{ Form::open(['route' => ['qty_adjustment.destroy', $adjustment->id], 'method' => 'DELETE'] ) }}
                                                <li>
                                                    <button type="submit" class="btn btn-link text-danger text-left w-100 py-2" onclick="return confirmDelete()"><i class="dripicons-trash mr-2"></i> Delete</button>
                                                </li>
                                                {{ Form::close() }}
                                            </ul>
                                        </div>
                                    </td>
                                </tr>
                                @endforeach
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
    $("ul#product").siblings('a').attr('aria-expanded','true');
    $("ul#product").addClass("show");
    $("ul#product #adjustment-list-menu").addClass("active");

    function confirmDelete() {
        if (confirm("Are you sure want to delete?")) {
            return true;
        }
        return false;
    }

    var adjustment_id = [];
    var user_verified = <?php echo json_encode(env('USER_VERIFIED')) ?>;

    $.ajaxSetup({
        headers: {
            'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
        }
    });

    var table = $('#adjustment-table').DataTable( {
        "order": [],
        'language': {
            'lengthMenu': '_MENU_ records per page',
             "info":      '<small>Showing _START_ - _END_ (_TOTAL_)</small>',
            "search":  'Search',
            'paginate': {
                    'previous': '<i class="dripicons-chevron-left"></i>',
                    'next': '<i class="dripicons-chevron-right"></i>'
            }
        },
        'columnDefs': [
            {
                "orderable": false,
                'targets': [0, 6]
            },
            {
                'checkboxes': {
                   'selectRow': true
                },
                'targets': 0
            }
        ],
        'select': { style: 'multi',  selector: 'td:first-child'},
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
                footer:true
            },
            {
                extend: 'csv',
                text: '<i title="export to csv" class="fa fa-file-text-o"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible'
                },
                footer:true
            },
            {
                extend: 'print',
                text: '<i title="print" class="fa fa-print"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible'
                },
                footer:true
            },
            {
                text: '<i title="delete" class="dripicons-cross"></i>',
                className: 'buttons-delete',
                action: function ( e, dt, node, config ) {
                    if(user_verified == '1') {
                        adjustment_id.length = 0;
                        $(':checkbox:checked').each(function(i){
                            if(i){
                                adjustment_id[i-1] = $(this).closest('tr').data('id');
                            }
                        });
                        if(adjustment_id.length && confirm("Are you sure want to delete?")) {
                            $.ajax({
                                type:'POST',
                                url:'qty_adjustment/deletebyselection',
                                data:{
                                    adjustmentIdArray: adjustment_id
                                },
                                success:function(data){
                                    alert(data);
                                }
                            });
                            dt.rows({ page: 'current', selected: true }).remove().draw(false);
                        }
                        else if(!adjustment_id.length)
                            alert('Nothing is selected!');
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
    } );
</script>
@endpush
