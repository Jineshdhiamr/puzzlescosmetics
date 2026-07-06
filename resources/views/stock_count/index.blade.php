@extends('layout.main') @section('content')
@if(session()->has('message'))
  <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('message') }}</div>
@endif
@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif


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
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    .card-header h4 {
        margin: 0;
        font-weight: 800;
        color: #1e293b;
        letter-spacing: -0.025em;
        font-size: 1.5rem;
    }

    .btn-info {
        background: #4f46e5;
        border: none;
        padding: 0.75rem 1.75rem;
        font-weight: 700;
        border-radius: 12px;
        box-shadow: 0 10px 15px -3px rgba(79, 70, 229, 0.3);
        transition: all 0.3s;
        color: white;
    }
    .btn-info:hover {
        background: #4338ca;
        transform: translateY(-2px);
        box-shadow: 0 20px 25px -5px rgba(79, 70, 229, 0.4);
        color: white;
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
        font-size: 0.95rem;
    }
    
    .badge-soft {
        padding: 0.5rem 1rem;
        border-radius: 10px;
        font-weight: 700;
        font-size: 0.8rem;
        letter-spacing: 0.02em;
    }
    .badge-soft-primary { background: #eef2ff; color: #4338ca; border: 1px solid #e0e7ff; }
    .badge-soft-info { background: #f0f9ff; color: #0369a1; border: 1px solid #e0f2fe; }
    .badge-soft-success { background: #f0fdf4; color: #15803d; border: 1px solid #dcfce7; }
    
    .action-link {
        color: #64748b;
        transition: all 0.2s;
        width: 32px;
        height: 32px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border-radius: 8px;
        background: #f8fafc;
    }
    .action-link:hover {
        color: #4f46e5;
        background: #eef2ff;
        transform: scale(1.1);
    }

    .modal-content {
        border-radius: 28px;
        border: none;
        box-shadow: 0 25px 70px -12px rgba(0, 0, 0, 0.3);
    }
    .modal-header {
        border-bottom: 1px solid #f1f5f9;
        padding: 2rem 2.5rem;
    }
    .modal-title {
        font-weight: 800;
        color: #1e293b;
        letter-spacing: -0.02em;
    }
    .modal-body {
        padding: 2.5rem;
    }
    
    .warehouse-badge {
        font-family: 'JetBrains Mono', monospace;
        font-weight: 700;
        color: #4f46e5;
        background: #f5f3ff;
        padding: 0.4rem 0.8rem;
        border-radius: 8px;
        font-size: 0.85rem;
    }
</style>

<div class="side-navbar-wrapper">
    <section>
        <div class="container-fluid">
            <div class="card">
                <div class="card-header">
                    <h4><i class="dripicons-list mr-2 text-indigo"></i> Stock Inventory Counts</h4>
                    <button class="btn btn-info shadow-sm" data-toggle="modal" data-target="#createModal">
                        <i class="dripicons-plus mr-2"></i> New Stock Count
                    </button>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table id="stock-count-table" class="table table-hover mb-0">
                            <thead>
                                <tr>
                                    <th class="not-exported" width="40"></th>
                                    <th>Date & Time</th>
                                    <th>Reference</th>
                                    <th>Warehouse</th>
                                    <th>Category Coverage</th>
                                    <th>Brand Coverage</th>
                                    <th>Count Type</th>
                                    <th class="not-exported" class="text-center">Initial</th>
                                    <th class="not-exported" class="text-center">Final</th>
                                    <th class="not-exported" width="120">Status/Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($lims_stock_count_all as $key => $stock_count)
                                <?php
                                    $warehouse = DB::table('warehouses')->find($stock_count->warehouse_id);
                                    $category_name = [];
                                    $brand_name = [];
                                    $initial_file = 'public/stock_count/' . $stock_count->initial_file;
                                    $final_file = 'public/stock_count/' . $stock_count->final_file;
                                ?>
                                <tr>
                                    <td>{{$key}}</td>
                                    <td>
                                        <div class="font-weight-bold">{{ date($general_setting->date_format, strtotime($stock_count->created_at->toDateString())) }}</div>
                                        <div class="text-muted small">{{ $stock_count->created_at->toTimeString() }}</div>
                                    </td>
                                    <td>
                                        <span class="font-weight-800 text-dark" style="letter-spacing: -0.01em;">{{ $stock_count->reference_no }}</span>
                                    </td>
                                    <td>
                                        <span class="warehouse-badge">{{ $warehouse->name }}</span>
                                    </td>
                                    <td>
                                        @if($stock_count->category_id)
                                            <div class="small text-muted font-weight-bold">
                                            @foreach(explode(",",$stock_count->category_id) as $cat_key=>$category_id)
                                                @php
                                                    $category = \DB::table('categories')->find($category_id);
                                                    $category_name[] = $category->name;
                                                @endphp
                                                @if($cat_key), @endif{{$category->name}}
                                            @endforeach
                                            </div>
                                        @else
                                            <span class="text-muted small">All Categories</span>
                                        @endif
                                    </td>
                                    <td>
                                        @if($stock_count->brand_id)
                                            <div class="small text-muted font-weight-bold">
                                            @foreach(explode(",",$stock_count->brand_id) as $brand_key=>$brand_id)
                                                @php
                                                    $brand = \DB::table('brands')->find($brand_id);
                                                    $brand_name[] = $brand->title;
                                                @endphp
                                                @if($brand_key), @endif{{$brand->title}}
                                            @endforeach
                                            </div>
                                        @else
                                            <span class="text-muted small">All Brands</span>
                                        @endif
                                    </td>
                                    <td>
                                        @if($stock_count->type == 'full')
                                            @php $type = 'Full' @endphp
                                            <span class="badge-soft badge-soft-primary">FULL COUNT</span>
                                        @else
                                            @php $type = 'Partial' @endphp
                                            <span class="badge-soft badge-soft-info">PARTIAL</span>
                                        @endif
                                    </td>
                                    <td class="text-center">
                                        <a download href="{{'public/stock_count/'.$stock_count->initial_file}}" class="action-link" title="Download Initial File"><i class="dripicons-download"></i></a>
                                    </td>
                                    <td class="text-center">
                                        @if($stock_count->final_file)
                                        <a download href="{{'public/stock_count/'.$stock_count->final_file}}" class="action-link" title="Download Final File"><i class="dripicons-download"></i></a>
                                        @else
                                        <span class="text-muted">---</span>
                                        @endif
                                    </td>
                                    <td>
                                        @if($stock_count->final_file)
                                            <button class="btn btn-sm btn-outline-success border-0 font-weight-bold final-report" data-stock_count='["{{date($general_setting->date_format, strtotime($stock_count->created_at->toDateString()))}}", "{{$stock_count->reference_no}}", "{{$warehouse->name}}", "{{$type}}", "{{implode(", ", $category_name)}}", "{{implode(", ", $brand_name)}}", "{{$initial_file}}", "{{$final_file}}", "{{$stock_count->id}}"]'>
                                                <i class="dripicons-document mr-1"></i> REPORT
                                            </button>
                                        @else
                                            <button class="btn btn-sm btn-primary rounded-pill px-3 finalize" data-id="{{$stock_count->id}}">
                                                <i class="dripicons-checkmark mr-1"></i> FINALIZE
                                            </button>
                                        @endif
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

<div id="createModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
    <div role="document" class="modal-dialog modal-lg">
      <div class="modal-content">
        {!! Form::open(['route' => 'stock-count.store', 'method' => 'post', 'files' => true]) !!}
        <div class="modal-header">
          <h5 id="exampleModalLabel" class="modal-title"><i class="dripicons-plus mr-2"></i> Count Stock</h5>
          <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i class="dripicons-cross"></i></span></button>
        </div>
        <div class="modal-body">
            <p class="text-muted small italic mb-4">The field labels marked with * are required.</p>
            <div class="row">
                <div class="col-md-6">
                    <div class="form-group">
                        <label class="font-weight-bold text-dark">Warehouse *</label>
                        <select required name="warehouse_id" id="warehouse_id" class="selectpicker form-control" data-live-search="true" data-live-search-style="begins" title="Select warehouse...">
                            @foreach($lims_warehouse_list as $warehouse)
                            <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                            @endforeach
                        </select>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group">
                        <label class="font-weight-bold text-dark">Type *</label>
                        <select class="form-control rounded-lg" name="type">
                            <option value="full">Full</option>
                            <option value="partial">Partial</option>
                        </select>
                    </div>
                </div>
                <div class="col-md-6" id="category">
                    <div class="form-group">
                        <label class="font-weight-bold text-dark">Category</label>
                        <select name="category_id[]" id="category_id" class="selectpicker form-control" data-live-search="true" data-live-search-style="begins" title="Select Category..." multiple>
                            @foreach($lims_category_list as $category)
                            <option value="{{$category->id}}">{{$category->name}}</option>
                            @endforeach
                        </select>
                    </div>
                </div>
                <div class="col-md-6" id="brand">
                    <div class="form-group">
                        <label class="font-weight-bold text-dark">Brand</label>
                        <select name="brand_id[]" id="brand_id" class="selectpicker form-control" data-live-search="true" data-live-search-style="begins" title="Select Brand..." multiple>
                            @foreach($lims_brand_list as $brand)
                            <option value="{{$brand->id}}">{{$brand->title}}</option>
                            @endforeach
                        </select>
                    </div>
                </div>
            </div>
            <div class="form-group mt-4 text-center">
              <button type="submit" class="btn btn-primary btn-lg px-5">
                <i class="fa fa-check-circle mr-2"></i> Submit
              </button>
            </div>
        </div>
        {{ Form::close() }}
      </div>
    </div>
</div>

<div id="finalizeModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
  <div role="document" class="modal-dialog">
    <div class="modal-content">
        {{ Form::open(['route' => 'stock-count.finalize', 'method' => 'POST', 'files' => true] ) }}
      <div class="modal-header">
        <h5 id="exampleModalLabel" class="modal-title"><i class="dripicons-checkmark mr-2"></i> Finalize Stock Count</h5>
        <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i class="dripicons-cross"></i></span></button>
      </div>
        <div class="modal-body">
            <p class="text-muted small mb-4 italic">Update the <strong>Counted</strong> column in the initial file and upload it here.</p>
            <div class="form-group">
                <label class="font-weight-bold text-dark">Upload File *</label>
                <input required type="file" name="final_file" class="form-control" />
            </div>
            <input type="hidden" name="stock_count_id">
            <div class="form-group">
                <label class="font-weight-bold text-dark">Note</label>
                <textarea rows="4" name="note" class="form-control rounded-lg" placeholder="Optional notes..."></textarea>
            </div>
            <div class="form-group mt-4 text-center">
                <button type="submit" class="btn btn-primary btn-lg px-5">
                    <i class="fa fa-check-circle mr-2"></i> Finalize Now
                </button>
              </div>
        </div>
      {{ Form::close() }}
    </div>
  </div>
</div>

<div id="stock-count-details" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
    <div role="document" class="modal-dialog">
        <div class="modal-content">
            <div class="container mt-3 pb-3">
                <div class="row border-bottom pb-2">
                    <div class="col-md-3">
                        <button id="print-btn" type="button" class="btn btn-default btn-sm d-print-none"><i class="dripicons-print"></i> Print</button>
                    </div>
                    <div class="col-md-6">
                        <h3 id="exampleModalLabel" class="modal-title text-center container-fluid">{{$general_setting->site_title}}</h3>
                    </div>
                    <div class="col-md-3">
                        <button type="button" id="close-btn" data-dismiss="modal" aria-label="Close" class="close d-print-none"><span aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                    </div>
                    <div class="col-md-12 text-center">
                        <i style="font-size: 15px;">Stock Count</i>
                    </div>
                </div>
                <br>
                <div id="stock-count-content">
                </div>
                <br>
                <table class="table table-bordered stockdif-list">
                    <thead>
                        <th>#</th>
                        <th>product</th>
                        <th>Expected</th>
                        <th>Counted</th>
                        <th>Difference</th>
                        <th>Cost</th>
                    </thead>
                    <tbody>
                    </tbody>
                </table>
                <div id="stock-count-footer"></div>
            </div>
        </div>
    </div>
</div>



@endsection
@push('scripts')
<script type="text/javascript">

    $("ul#product").siblings('a').attr('aria-expanded','true');
    $("ul#product").addClass("show");
    $("ul#product #stock-count-menu").addClass("active");

    $("#category, #brand").hide();

    $('select[name=type]').on('change', function(){
        if($(this).val() == 'partial')
            $("#category, #brand").show(500);
        else
            $("#category, #brand").hide(500);
    });

    $(document).on('click', '.finalize', function(){
        $('input[name="stock_count_id"]').val($(this).data('id'));
        $('#finalizeModal').modal('show');
    });

    $(document).on('click', '.final-report', function(){
        var stock_count = $(this).data('stock_count');
        var htmltext = '<strong>Date: </strong>'+stock_count[0]+'<br><strong>reference: </strong>'+stock_count[1]+'<br><strong>Warehouse: </strong>'+stock_count[2]+'<br><strong>Type: </strong>'+stock_count[3];
        if(stock_count[4])
            htmltext += '<br><strong>category: </strong>'+stock_count[4];
        if(stock_count[5])
            htmltext += '<br><strong>Brand: </strong>'+stock_count[5];
        htmltext += '<br><span class="d-print-none mt-1"><strong>Files: </strong>&nbsp;&nbsp;<a href="'+stock_count[6]+'" class="btn btn-sm btn-primary"><i class="dripicons-download"></i> Initial File</a>&nbsp;&nbsp;<a href="'+stock_count[7]+'" class="btn btn-sm btn-info"><i class="dripicons-download"></i> Final File</a></span>';
        $.get('stock-count/stockdif/' + stock_count[8], function(data){
            $(".stockdif-list tbody").remove();
            var name_code = data[0];
            var expected = data[1];
            var counted = data[2];
            var dif = data[3];
            var cost = data[4];
            var newBody = $("<tbody>");
            if(name_code){
                $('.stockdif-list').removeClass('d-none')
                $.each(name_code, function(index){
                    var newRow = $("<tr>");
                    var cols = '';
                    cols += '<td><strong>' + (index+1) + '</strong></td>';
                    cols += '<td>' + name_code[index] + '</td>';
                    cols += '<td>' + parseFloat(expected[index]).toFixed(2) + '</td>';
                    cols += '<td>' + parseFloat(counted[index]).toFixed(2) + '</td>';
                    cols += '<td>' + parseFloat(dif[index]).toFixed(2) + '</td>';
                    cols += '<td>' + parseFloat(cost[index]).toFixed(2) + '</td>';
                    newRow.append(cols);
                    newBody.append(newRow);
                });

                if( !parseInt(data[5]) ) {
                    htmlFooter = '<a class="btn btn-primary d-print-none" href="stock-count/'+stock_count[8]+'/qty_adjustment"><i class="dripicons-plus"></i> Add Adjustment</a>';
                    $('#stock-count-footer').html(htmlFooter);
                }
            }
            else{
                $('.stockdif-list').addClass('d-none');
                $('#stock-count-footer').html('');
            }

            /*var newRow = $("<tr>");
            cols = '';
            cols += '<td colspan=6><strong>Order Discount:</strong></td>';
            cols += '<td>' + sale[19] + '</td>';
            newRow.append(cols);
            newBody.append(newRow);


            newRow.append(cols);
            newBody.append(newRow);*/

            $("table.stockdif-list").append(newBody);
        });

        $('#stock-count-content').html(htmltext);
        $('#stock-count-details').modal('show');
    });

    $(document).on("click", "#print-btn", function(){
          var divToPrint=document.getElementById('stock-count-details');
          var newWin=window.open('','Print-Window');
          newWin.document.open();
          newWin.document.write('<link rel="stylesheet" href="<?php echo asset('vendor/bootstrap/css/bootstrap.min.css') ?>" type="text/css"><style type="text/css">@media print {.modal-dialog { max-width: 1000px;} }</style><body onload="window.print()">'+divToPrint.innerHTML+'</body>');
          newWin.document.close();
          setTimeout(function(){newWin.close();},10);
    });

    $('#stock-count-table').DataTable( {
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
                'targets': [0, 7, 8, 9]
            },
            {
                'render': function(data, type, row, meta){
                    if(type === 'display'){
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
        'select': { style: 'multi',  selector: 'td:first-child'},
        'lengthMenu': [[10, 25, 50, -1], [10, 25, 50, "All"]],
        dom: '<"row"lfB>rtip',
        buttons: [
            {
                extend: 'pdf',
                text: '<i title="export to pdf" class="fa fa-file-pdf-o"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible',
                },
            },
            {
                extend: 'csv',
                text: '<i title="export to csv" class="fa fa-file-text-o"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible',
                },
            },
            {
                extend: 'print',
                text: '<i title="print" class="fa fa-print"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible',
                },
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
