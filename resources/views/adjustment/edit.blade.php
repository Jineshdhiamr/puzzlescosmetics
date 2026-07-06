@extends('layout.main')
@section('content')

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
        transition: all 0.2s;
    }
    .form-control:focus {
        border-color: #4f46e5;
        box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.1);
    }

    .reference-box {
        background: #eef2ff;
        padding: 0.75rem 1.25rem;
        border-radius: 12px;
        color: #4338ca;
        font-weight: 800;
        display: inline-flex;
        align-items: center;
        font-family: 'JetBrains Mono', monospace;
        border: 1px solid #e0e7ff;
    }

    .search-container {
        max-width: 700px;
        margin: 2.5rem auto;
    }
    .search-box {
        background: #fff;
        border-radius: 20px;
        box-shadow: 0 15px 35px rgba(0,0,0,0.08);
        padding: 0.5rem;
        display: flex;
        align-items: center;
        border: 1px solid #f1f5f9;
        transition: all 0.3s ease;
    }
    .search-box:focus-within {
        transform: translateY(-2px);
        box-shadow: 0 20px 45px rgba(0,0,0,0.12);
    }
    .search-box i {
        color: #94a3b8;
        margin: 0 1.25rem;
        font-size: 1.25rem;
    }
    .search-box input {
        border: none !important;
        background: transparent;
        font-size: 1.1rem;
        padding: 1rem 0;
        width: 100%;
    }
    .search-box input:focus {
        box-shadow: none;
    }

    .table.order-list thead th {
        background: #f8fafc;
        color: #64748b;
        font-weight: 700;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.05em;
        border: none;
        padding: 1.25rem 1rem;
    }
    .table.order-list tbody td {
        padding: 1.25rem 1rem;
        vertical-align: middle;
        border-bottom: 1px solid #f1f5f9;
    }
    
    .qty-input {
        max-width: 120px;
        text-align: center;
        font-weight: 700;
        background: #fcfdfe !important;
    }

    .btn-primary {
        background: #4f46e5;
        border: none;
        padding: 1rem 3rem;
        font-weight: 700;
        border-radius: 14px;
        box-shadow: 0 10px 15px -3px rgba(79, 70, 229, 0.3);
        transition: all 0.3s;
    }
    .btn-primary:hover {
        background: #4338ca;
        transform: translateY(-2px);
        box-shadow: 0 20px 25px -5px rgba(79, 70, 229, 0.4);
    }

    .tfoot {
        background: #f8fafc;
        font-weight: 800;
        color: #1e293b;
        font-size: 1.1rem;
    }
</style>

<div class="side-navbar-wrapper">
    <section class="forms">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-12">
                    <div class="card mt-4">
                        <div class="card-header">
                            <h4><i class="dripicons-to-do mr-2 text-indigo"></i> Edit Stock Adjustment</h4>
                        </div>
                        <div class="card-body p-4 p-md-5">
                            {!! Form::open(['route' => ['qty_adjustment.update', $lims_adjustment_data->id], 'method' => 'put', 'files' => true, 'id' => 'adjustment-form']) !!}
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label class="d-block">Reference Number</label>
                                        <div class="reference-box"><i class="dripicons-hash mr-2 small"></i> {{$lims_adjustment_data->reference_no}}</div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Warehouse <span class="text-danger">*</span></label>
                                        <select required id="warehouse_id" name="warehouse_id" class="selectpicker form-control" data-live-search="true" title="Select warehouse...">
                                            @foreach($lims_warehouse_list as $warehouse)
                                            <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                                            @endforeach
                                        </select>
                                        <input type="hidden" name="warehouse_id_hidden" value="{{$lims_adjustment_data->warehouse_id}}">
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Update Document</label>
                                        <div class="custom-file">
                                            <input type="file" name="document" class="form-control" >
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="search-container">
                                <div class="search-box">
                                    <i class="fa fa-barcode"></i>
                                    <input type="text" name="product_code_name" id="lims_productcodeSearch" placeholder="Add more products..." class="form-control" />
                                </div>
                            </div>

                            <div class="mt-5">
                                <h5 class="font-weight-bold text-dark mb-4 px-2">Adjustment Inventory List</h5>
                                <div class="table-responsive">
                                    <table id="myTable" class="table order-list">
                                        <thead>
                                            <tr>
                                                <th>Product</th>
                                                <th>Item Code</th>
                                                <th width="180" class="text-center">Quantity</th>
                                                <th width="220">Adjustment Type</th>
                                                <th width="80" class="text-right">Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            @foreach($lims_product_adjustment_data as $product_adjustment_data)
                                            <tr>
                                            <?php
                                               $product = DB::table('products')->find($product_adjustment_data->product_id);
                                               if($product_adjustment_data->variant_id) {
                                                    $product_variant = \App\ProductVariant::select('id', 'item_code')->FindExactProduct($product_adjustment_data->product_id, $product_adjustment_data->variant_id)->first();
                                                    $product->code = $product_variant->item_code;
                                                    $product_variant_id = $product_variant->id;
                                               }
                                               else
                                                    $product_variant_id = null;
                                            ?>
                                            <td class="font-weight-bold text-dark">{{$product->name}}</td>
                                            <td class="text-muted small font-weight-bold">{{$product->code}}</td>
                                            <td><input type="number" class="form-control qty text-center font-weight-bold" name="qty[]" value="{{$product_adjustment_data->qty}}" required step="any" /></td>
                                            <td class="action">
                                                <select name="action[]" class="form-control act-val rounded-lg font-weight-bold">
                                                    @if($product_adjustment_data->action == '+')
                                                    <option value="+">Addition (+)</option>
                                                    <option value="-">Subtraction (-)</option>
                                                    @else
                                                    <option value="-">Subtraction (-)</option><option value="+">Addition (+)</option>
                                                    @endif
                                                </select>
                                            </td>
                                            <td class="text-right">
                                                <button type="button" class="ibtnDel btn btn-link text-danger p-0" style="font-size:1.25rem;"><i class="dripicons-trash"></i></button>
                                                <input type="hidden" name="product_code[]" class="product-code" value="{{$product->code}}" />
                                                <input type="hidden" class="product-id" name="product_id[]" value="{{$product->id}}" />
                                                <input type="hidden" name="product_variant_id[]" value="{{$product_variant_id}}" />
                                            </td>
                                            </tr>
                                            @endforeach
                                        </tbody>
                                        <tfoot class="tfoot">
                                            <tr>
                                                <th colspan="2" class="py-4 px-4 text-muted">Total Adjusted Items</th>
                                                <th id="total-qty" class="py-4 text-center">0</th>
                                                <th colspan="2"></th>
                                            </tr>
                                        </tfoot>
                                    </table>
                                </div>
                            </div>

                            <div class="row mt-5">
                                <div class="col-md-12">
                                    <div class="form-group">
                                        <label>Adjustment Remarks / Notes</label>
                                        <textarea rows="5" class="form-control" name="note" placeholder="Provide a brief explanation for this adjustment...">{{$lims_adjustment_data->note}}</textarea>
                                    </div>
                                </div>
                            </div>

                            <div class="mt-5 pt-4 border-top">
                                <div class="row justify-content-center">
                                    <div class="col-md-4">
                                        <input type="hidden" name="total_qty" />
                                        <input type="hidden" name="item" />
                                        <button type="submit" class="btn btn-primary btn-lg btn-block shadow-lg" id="submit-button">
                                            <i class="fa fa-sync-alt mr-2"></i> Update Adjustment
                                        </button>
                                    </div>
                                </div>
                            </div>
                            {!! Form::close() !!}
                        </div>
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
// array data depend on warehouse
var lims_product_array = [];
var product_code = [];
var product_name = [];
var product_qty = [];

var exist_code = [];
var exist_qty = [];

var rownumber = $('table.order-list tbody tr:last').index();

for(rowindex  =0; rowindex <= rownumber; rowindex++){
    exist_code.push($('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('td:nth-child(2)').text());
    var quantity = parseFloat($('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val());
    exist_qty.push(quantity);
}

	$('.selectpicker').selectpicker({
	    style: 'btn-link',
	});
	//assigning value
	$('select[name="warehouse_id"]').val($('input[name="warehouse_id_hidden"]').val());
	$('.selectpicker').selectpicker('refresh');
	calculateTotal();

	$('#lims_productcodeSearch').on('input', function(){
	    var warehouse_id = $('#warehouse_id').val();
	    temp_data = $('#lims_productcodeSearch').val();

	    if(!warehouse_id){
	        $('#lims_productcodeSearch').val(temp_data.substring(0, temp_data.length - 1));
	        alert('Please select Warehouse!');
	    }
	});

	var id = $('#warehouse_id').val();
    $.get('../getproduct/' + id, function(data) {
        lims_product_array = [];
        product_code = data[0];
        product_name = data[1];
        product_qty = data[2];
        $.each(product_code, function(index) {
            if(exist_code.includes(product_code[index])) {
                pos = exist_code.indexOf(product_code[index]);
                product_qty[index] = product_qty[index] + exist_qty[pos];
            }
            lims_product_array.push(product_code[index] + ' (' + product_name[index] + ')');
        });
    });

	var lims_productcodeSearch = $('#lims_productcodeSearch');

	lims_productcodeSearch.autocomplete({
	    source: function(request, response) {
	        var matcher = new RegExp(".?" + $.ui.autocomplete.escapeRegex(request.term), "i");
	        response($.grep(lims_product_array, function(item) {
	            return matcher.test(item);
	        }));
	    },
        response: function(event, ui) {
            if (ui.content.length == 1) {
                var data = ui.content[0].value;
                $(this).autocomplete( "close" );
                productSearch(data);
            };
        },
	    select: function(event, ui) {
	        var data = ui.item.value;
            productSearch(data);
	    }
	});

	$('select[name="warehouse_id"]').on('change', function() {
	    var id = $('#warehouse_id').val();
	    $.get('../getproduct/' + id, function(data) {
	        lims_product_array = [];
	        product_code = data[0];
	        product_name = data[1];
	        product_qty = data[2];
	        $.each(product_code, function(index) {
	            lims_product_array.push(product_code[index] + ' (' + product_name[index] + ')');
	        });
	    });
	});

	$("#myTable").on('input', '.qty', function() {
	    rowindex = $(this).closest('tr').index();
	    checkQuantity($(this).val(), true);
	});

	$("table.order-list tbody").on("click", ".ibtnDel", function(event) {
	    rowindex = $(this).closest('tr').index();
	    $(this).closest("tr").remove();
	    calculateTotal();
	});

    $(window).keydown(function(e){
        if (e.which == 13) {
            var $targ = $(e.target);
            if (!$targ.is("textarea") && !$targ.is(":button,:submit")) {
                var focusNext = false;
                $(this).find(":input:visible:not([disabled],[readonly]), a").each(function(){
                    if (this === e.target) {
                        focusNext = true;
                    }
                    else if (focusNext){
                        $(this).focus();
                        return false;
                    }
                });
                return false;
            }
        }
    });

    $('#adjustment-form').on('submit',function(e){
        var rownumber = $('table.order-list tbody tr:last').index();
        if (rownumber < 0) {
            alert("Please insert product to order table!")
            e.preventDefault();
        }
    });

    function productSearch(data){
        $.ajax({
            type: 'GET',
            url: '../lims_product_search',
            data: {
                data: data
            },
            success: function(data) {
                var flag = 1;
                $(".product-code").each(function(i) {
                    if ($(this).val() == data[1]) {
                        rowindex = i;
                        var qty = parseFloat($('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ') .qty').val()) + 1;
                        $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ') .qty').val(qty);
                        checkQuantity(qty);
                        flag = 0;
                    }
                });
                $("input[name='product_code_name']").val('');
                if(flag){
                    var newRow = $("<tr>");
                    var cols = '';
                    cols += '<td>' + data[0] + '</td>';
                    cols += '<td>' + data[1] + '</td>';
                    cols += '<td><input type="number" class="form-control qty" name="qty[]" value="1" required step="any"/></td>';
                    cols += '<td class="action"><select name="action[]" class="form-control act-val rounded-lg"><option value="-">Subtraction</option><option value="+">Addition</option></select></td>';
                    cols += '<td class="text-right"><button type="button" class="ibtnDel btn btn-link text-danger p-0" style="font-size:1.25rem;"><i class="dripicons-trash"></i></button></td>';
                    cols += '<input type="hidden" class="product-code" name="product_code[]" value="' + data[1] + '"/>';
                    cols += '<input type="hidden" class="product-id" name="product_id[]" value="' + data[2] + '"/>';
                    cols += '<input type="hidden" name="product_variant_id[]" value="' + data[3] + '"/>';

                    newRow.append(cols);
                    $("table.order-list tbody").append(newRow);
                    $('.selectpicker').selectpicker('refresh');
                    rowindex = newRow.index();
                    calculateTotal();
                }
            }
        });
    }

	function checkQuantity(qty) {
	    var row_product_code = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('td:nth-child(2)').text();
        var action = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.act-val').val();
	    var pos = product_code.indexOf(row_product_code);
	    if ( (qty > parseFloat(product_qty[pos])) && (action == '-') ) {
	        alert('Quantity exceeds stock quantity!');
            var row_qty = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val();
            row_qty = row_qty.substring(0, row_qty.length - 1);
            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val(row_qty);
	    }
	    else {
	        $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val(qty);
	    }
        calculateTotal();
	}

	function calculateTotal() {
	    var total_qty = 0;
	    $(".qty").each(function() {

	        if ($(this).val() == '') {
	            total_qty += 0;
	        } else {
	            total_qty += parseFloat($(this).val());
	        }
	    });
	    $("#total-qty").text(total_qty);
	    $('input[name="total_qty"]').val(total_qty);
	    $('input[name="item"]').val($('table.order-list tbody tr:last').index() + 1);
	}
</script>
@endpush
