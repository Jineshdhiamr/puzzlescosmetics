@extends('layout.main') @section('content')
    @if(session()->has('not_permitted'))
        <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
    @endif

<style>
    .card {
        border-radius: 24px;
        border: none;
        box-shadow: 0 10px 40px rgba(0,0,0,0.04);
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
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.05em;
        margin-bottom: 0.75rem;
    }
    .form-control {
        border-radius: 12px;
        padding: 0.75rem 1rem;
        border: 1px solid #e2e8f0;
        height: auto;
        font-weight: 500;
        transition: all 0.2s;
    }
    .form-control:focus {
        border-color: #4f46e5;
        box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.1);
    }

    .reference-id {
        background: #f8fafc;
        padding: 1rem 1.5rem;
        border-radius: 12px;
        border: 1px dashed #cbd5e1;
        display: inline-block;
        color: #4338ca;
        font-weight: 800;
        font-family: monospace;
    }

    .search-box {
        border-radius: 16px;
        overflow: hidden;
        box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05);
        border: 1px solid #e2e8f0;
    }
    .search-box button {
        background: #f8fafc;
        border: none;
        padding: 0 1.5rem;
        color: #64748b;
    }
    .search-box input {
        border: none;
        padding: 1.25rem 1rem;
        font-weight: 600;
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
        padding: 1.25rem 1rem;
        vertical-align: middle;
        border-bottom: 1px solid #f1f5f9;
    }

    .totals {
        background: #f8fafc;
        border-radius: 16px;
        overflow: hidden;
        margin-top: 2rem;
    }
    .totals td {
        border: none !important;
        padding: 1.5rem !important;
        font-size: 0.95rem;
    }
    .totals span {
        font-weight: 800;
        color: #1e293b;
        font-size: 1.1rem;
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
        box-shadow: 0 20px 25px -5px rgba(79, 70, 229, 0.4);
    }
</style>

<div class="side-navbar-wrapper">
    <section class="forms">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-12">
                    <div class="card mt-4">
                        <div class="card-header">
                            <h4><i class="dripicons-document-edit mr-2 text-indigo"></i> Update Sale Return</h4>
                        </div>
                        <div class="card-body">
                            <p class="text-muted mb-4"><i class="fa fa-info-circle mr-1"></i> Modifying return data will update inventory levels and financial records.</p>
                            {!! Form::open(['route' => ['return-sale.update', $lims_return_data->id], 'method' => 'put', 'id' => 'payment-form', 'files' => true]) !!}
                            <div class="row">
                                <div class="col-md-12">
                                    <div class="row mb-4">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label>Return Reference</label>
                                                <div class="d-block mt-1">
                                                    <span class="reference-id">{{ $lims_return_data->reference_no }}</span>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label>Customer Selection *</label>
                                                <input type="hidden" name="customer_id_hidden" value="{{ $lims_return_data->customer_id }}" />
                                                <select required name="customer_id" class="selectpicker form-control"
                                                    data-live-search="true" id="customer-id" data-live-search-style="contains"
                                                    title="Choose customer...">
                                                    @foreach($lims_customer_list as $customer)
                                                        <option value="{{$customer->id}}">
                                                            {{$customer->name . ' (' . $customer->phone_number . ') (' . $customer->city . ')'}}
                                                        </option>
                                                    @endforeach
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row mb-4">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label>Receiving Warehouse *</label>
                                                <input type="hidden" name="warehouse_id_hidden" value="{{$lims_return_data->warehouse_id}}" />
                                                <select required id="warehouse_id" name="warehouse_id"
                                                    class="selectpicker form-control" data-live-search="true"
                                                    data-live-search-style="contains" title="Choose warehouse...">
                                                    @foreach($lims_warehouse_list as $warehouse)
                                                        <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                                                    @endforeach
                                                </select>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label>Assigned Biller *</label>
                                                <input type="hidden" name="biller_id_hidden" value="{{$lims_return_data->biller_id}}" />
                                                <select required name="biller_id" class="selectpicker form-control"
                                                    data-live-search="true" data-live-search-style="contains"
                                                    title="Choose Biller...">
                                                    @foreach($lims_biller_list as $biller)
                                                        <option value="{{$biller->id}}">
                                                            {{$biller->name . ' (' . $biller->company_name . ')'}}</option>
                                                    @endforeach
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-md-12 mt-2">
                                            <label>Scan or Search Product</label>
                                            <div class="search-box input-group">
                                                <button type="button" class="btn btn-secondary"><i
                                                        class="fa fa-barcode"></i></button>
                                                <input type="text" name="product_code_name" id="lims_productcodeSearch"
                                                    placeholder="Type product code or name to begin selection..."
                                                    class="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row mt-5">
                                        <div class="col-md-12">
                                            <h5 class="font-weight-bold mb-3">Return Item List *</h5>
                                            <div class="table-responsive">
                                                <table id="myTable" class="table table-hover order-list">
                                                    <thead>
                                                        <tr>
                                                            <th>Product Name</th>
                                                            <th>Code</th>
                                                            <th>Batch No</th>
                                                            <th width="120">Quantity</th>
                                                            <th>Net Unit Price</th>
                                                            <th>Discount</th>
                                                            <th>Tax</th>
                                                            <th class="text-right">Subtotal</th>
                                                            <th width="50"><i class="dripicons-trash"></i></th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <?php
                                                            $temp_unit_name = [];
                                                            $temp_unit_operator = [];
                                                            $temp_unit_operation_value = [];
                                                        ?>
                                                        @foreach($lims_product_return_data as $product_return)
                                                            <tr>
                                                                <?php
                                                                    $product_data = DB::table('products')->find($product_return->product_id);
                                                                    if ($product_return->variant_id) {
                                                                        $product_variant_data = \App\ProductVariant::select('id', 'item_code')->FindExactProduct($product_data->id, $product_return->variant_id)->first();
                                                                        $product_variant_id = $product_variant_data->id;
                                                                        $product_data->code = $product_variant_data->item_code;
                                                                    } else
                                                                        $product_variant_id = null;
                                                                    if ($product_data->tax_method == 1) {
                                                                        $product_price = $product_return->net_unit_price + ($product_return->discount / $product_return->qty);
                                                                    } elseif ($product_data->tax_method == 2) {
                                                                        $product_price = ($product_return->total / $product_return->qty) + ($product_return->discount / $product_return->qty);
                                                                    }

                                                                    $tax = DB::table('taxes')->where('rate', $product_return->tax_rate)->first();
                                                                    $unit_name = array();
                                                                    $unit_operator = array();
                                                                    $unit_operation_value = array();
                                                                    if ($product_data->type == 'standard') {
                                                                        $units = DB::table('units')->where('base_unit', $product_data->unit_id)->orWhere('id', $product_data->unit_id)->get();

                                                                        foreach ($units as $unit) {
                                                                            if ($product_return->sale_unit_id == $unit->id) {
                                                                                array_unshift($unit_name, $unit->unit_name);
                                                                                array_unshift($unit_operator, $unit->operator);
                                                                                array_unshift($unit_operation_value, $unit->operation_value);
                                                                            } else {
                                                                                $unit_name[] = $unit->unit_name;
                                                                                $unit_operator[] = $unit->operator;
                                                                                $unit_operation_value[] = $unit->operation_value;
                                                                            }
                                                                        }
                                                                        if ($unit_operator[0] == '*') {
                                                                            $product_price = $product_price / $unit_operation_value[0];
                                                                        } elseif ($unit_operator[0] == '/') {
                                                                            $product_price = $product_price * $unit_operation_value[0];
                                                                        }

                                                                    } else {
                                                                        $unit_name[] = 'n/a' . ',';
                                                                        $unit_operator[] = 'n/a' . ',';
                                                                        $unit_operation_value[] = 'n/a' . ',';
                                                                    }
                                                                    $temp_unit_name = $unit_name = implode(",", $unit_name) . ',';
                                                                    $temp_unit_operator = $unit_operator = implode(",", $unit_operator) . ',';
                                                                    $temp_unit_operation_value = $unit_operation_value = implode(",", $unit_operation_value) . ',';
                                                                    $product_batch_data = \App\ProductBatch::select('batch_no')->find($product_return->product_batch_id);
                                                                ?>
                                                                <td>{{$product_data->name}} <button type="button"
                                                                        class="edit-product btn btn-link p-0 ml-1 text-primary" data-toggle="modal"
                                                                        data-target="#editModal"> <i
                                                                            class="dripicons-document-edit"></i></button> </td>
                                                                <td>{{$product_data->code}}</td>
                                                                @if($product_batch_data)
                                                                    <td>
                                                                        <input type="hidden" class="product-batch-id"
                                                                            name="product_batch_id[]"
                                                                            value="{{$product_return->product_batch_id}}">
                                                                        <input type="text" class="form-control batch-no"
                                                                            name="batch_no[]"
                                                                            value="{{$product_batch_data->batch_no}}" required />
                                                                    </td>
                                                                @else
                                                                    <td>
                                                                        <input type="hidden" class="product-batch-id"
                                                                            name="product_batch_id[]" value="">
                                                                        <input type="text" class="form-control batch-no"
                                                                            name="batch_no[]" value="" disabled />
                                                                    </td>
                                                                @endif
                                                                <td><input type="number" class="form-control qty" name="qty[]"
                                                                        value="{{$product_return->qty}}" required step="any" />
                                                                </td>
                                                                <td class="net_unit_price">
                                                                    {{ number_format((float) $product_return->net_unit_price, 0, '.', '') }}
                                                                </td>
                                                                <td class="discount">
                                                                    {{ number_format((float) $product_return->discount, 0, '.', '') }}
                                                                </td>
                                                                <td class="tax">
                                                                    {{ number_format((float) $product_return->tax, 0, '.', '') }}
                                                                </td>
                                                                <td class="sub-total text-right">
                                                                    {{ number_format((float) $product_return->total, 0, '.', '') }}
                                                                </td>
                                                                <td><button type="button"
                                                                        class="ibtnDel btn btn-md btn-danger rounded-circle p-1"><i class="dripicons-trash"></i></button>
                                                                </td>
                                                                <input type="hidden" class="product-code" name="product_code[]"
                                                                    value="{{$product_data->code}}" />
                                                                <input type="hidden" name="product_id[]" class="product-id"
                                                                    value="{{$product_data->id}}" />
                                                                <input type="hidden" name="product_variant_id[]"
                                                                    value="{{$product_variant_id}}" />
                                                                <input type="hidden" class="product-price"
                                                                    name="product_price[]" value="{{$product_price}}" />
                                                                <input type="hidden" class="sale-unit" name="sale_unit[]"
                                                                    value="{{$unit_name}}" />
                                                                <input type="hidden" class="sale-unit-operator"
                                                                    value="{{$unit_operator}}" />
                                                                <input type="hidden" class="sale-unit-operation-value"
                                                                    value="{{$unit_operation_value}}" />
                                                                <input type="hidden" class="net_unit_price"
                                                                    name="net_unit_price[]"
                                                                    value="{{$product_return->net_unit_price}}" />
                                                                <input type="hidden" class="discount-value" name="discount[]"
                                                                    value="{{$product_return->discount}}" />
                                                                <input type="hidden" class="tax-rate" name="tax_rate[]"
                                                                    value="{{$product_return->tax_rate}}" />
                                                                @if($tax)
                                                                    <input type="hidden" class="tax-name" value="{{$tax->name}}" />
                                                                @else
                                                                    <input type="hidden" class="tax-name" value="No Tax" />
                                                                @endif
                                                                <input type="hidden" class="tax-method"
                                                                    value="{{$product_data->tax_method}}" />
                                                                <input type="hidden" class="tax-value" name="tax[]"
                                                                    value="{{$product_return->tax}}" />
                                                                <input type="hidden" class="subtotal-value" name="subtotal[]"
                                                                    value="{{$product_return->total}}" />
                                                                <input type="hidden" class="imei-number" name="imei_number[]"
                                                                    value="{{$product_return->imei_number}}" />
                                                            </tr>
                                                        @endforeach
                                                    </tbody>
                                                    <tfoot class="tfoot active bg-light">
                                                        <th colspan="2" class="font-weight-bold">Summary Totals</th>
                                                        <th></th>
                                                        <th id="total-qty">{{$lims_return_data->total_qty}}</th>
                                                        <th></th>
                                                        <th id="total-discount">
                                                            {{ number_format((float) $lims_return_data->total_discount, 0, '.', '') }}
                                                        </th>
                                                        <th id="total-tax">
                                                            {{ number_format((float) $lims_return_data->total_tax, 0, '.', '')}}
                                                        </th>
                                                        <th id="total" class="text-right font-weight-bold">
                                                            {{ number_format((float) $lims_return_data->total_price, 0, '.', '') }}
                                                        </th>
                                                        <th></th>
                                                    </tfoot>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row mt-4">
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <input type="hidden" name="order_tax_rate_hidden" value="{{$lims_return_data->order_tax_rate}}">
                                                <label>Return Tax Rate</label>
                                                <select class="form-control" name="order_tax_rate">
                                                    <option value="0">No Tax Applicable</option>
                                                    @foreach($lims_tax_list as $tax)
                                                        <option value="{{$tax->rate}}">{{$tax->name}}</option>
                                                    @endforeach
                                                </select>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label>Evidence Document</label>
                                                <div class="custom-file">
                                                    <input type="file" name="document" class="form-control" />
                                                    <small class="text-muted mt-1 d-block">Supported: jpg, png, pdf, csv, docx, xlsx</small>
                                                </div>
                                                @if($errors->has('extension'))
                                                    <span class="text-danger small">
                                                        <strong>{{ $errors->first('extension') }}</strong>
                                                    </span>
                                                @endif
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row mt-3">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label>Public Return Note</label>
                                                <textarea rows="4" class="form-control" name="return_note" placeholder="Enter details visible to customer...">{{ $lims_return_data->return_note }}</textarea>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label>Internal Staff Note</label>
                                                <textarea rows="4" class="form-control" name="staff_note" placeholder="Enter private internal remarks...">{{ $lims_return_data->staff_note }}</textarea>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="form-group mt-4 text-right">
                                        <input type="submit" value="Finalize Updates" class="btn btn-primary btn-lg px-5 shadow" id="submit-button">
                                    </div>
                                </div>
                            </div>
                            {!! Form::close() !!}
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="container-fluid">
            <table class="table table-condensed totals mt-0 mb-5">
                <tr>
                    <td><strong>Items Count</strong>
                        <span class="pull-right" id="item">0.00</span>
                    </td>
                    <td><strong>Pre-tax Total</strong>
                        <span class="pull-right" id="subtotal">0.00</span>
                    </td>
                    <td><strong>Aggregate Tax</strong>
                        <span class="pull-right" id="order_tax">0.00</span>
                    </td>
                    <td><strong class="text-indigo">Payable Grand Total</strong>
                        <span class="pull-right text-indigo" id="grand_total">0.00</span>
                    </td>
                </tr>
            </table>
        </div>
    </section>
</div>

        <div id="editModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
            class="modal fade text-left">
            <div role="document" class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 id="modal_header" class="modal-title"> </h5>
                        <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span
                                aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                    </div>
                    <div class="modal-body">
                        <form>
                            <div class="row modal-element">
                                <div class="col-md-4 form-group">
                                    <label>Quantity</label>
                                    <input type="number" name="edit_qty" class="form-control" step="any">
                                </div>
                                <div class="col-md-4 form-group">
                                    <label>Unit Discount</label>
                                    <input type="number" name="edit_discount" class="form-control" step="any">
                                </div>
                                <div class="col-md-4 form-group">
                                    <label>Unit Price</label>
                                    <input type="number" name="edit_unit_price" class="form-control" step="any">
                                </div>
                                <?php
    $tax_name_all[] = 'No Tax';
    $tax_rate_all[] = 0;
    foreach ($lims_tax_list as $tax) {
        $tax_name_all[] = $tax->name;
        $tax_rate_all[] = $tax->rate;
    }
                                ?>
                                <div class="col-md-4 form-group">
                                    <label>Tax Rate</label>
                                    <select name="edit_tax_rate" class="form-control selectpicker">
                                        @foreach($tax_name_all as $key => $name)
                                            <option value="{{$key}}">{{$name}}</option>
                                        @endforeach
                                    </select>
                                </div>
                                <div id="edit_unit" class="col-md-4 form-group">
                                    <label>Product Unit</label>
                                    <select name="edit_unit" class="form-control selectpicker">
                                    </select>
                                </div>
                            </div>
                            <button type="button" name="update_btn" class="btn btn-primary">update</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        <!-- add cash register modal -->
        <div id="cash-register-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
            class="modal fade text-left">
            <div role="document" class="modal-dialog">
                <div class="modal-content">
                    {!! Form::open(['route' => 'cashRegister.store', 'method' => 'post']) !!}
                    <div class="modal-header">
                        <h5 id="exampleModalLabel" class="modal-title">Add Cash Register</h5>
                        <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span
                                aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                    </div>
                    <div class="modal-body">
                        <p class="italic"><small>The field labels marked with * are required input fields.</small></p>
                        <div class="row">
                            <div class="col-md-6 form-group warehouse-section">
                                <label>Warehouse *</strong> </label>
                                <select required name="warehouse_id" class="selectpicker form-control"
                                    data-live-search="true" data-live-search-style="contains" title="Select warehouse...">
                                    @foreach($lims_warehouse_list as $warehouse)
                                        <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                                    @endforeach
                                </select>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Cash in Hand *</strong> </label>
                                <input type="number" name="cash_in_hand" required class="form-control">
                            </div>
                            <div class="col-md-12 form-group">
                                <button type="submit" class="btn btn-primary">submit</button>
                            </div>
                        </div>
                    </div>
                    {{ Form::close() }}
                </div>
            </div>
        </div>
    </section>

@endsection

@push('scripts')
    <script type="text/javascript">
        $("ul#return").siblings('a').attr('aria-expanded', 'true');
        $("ul#return").addClass("show");
        $("ul#return #sale-return-menu").addClass("active");
        // array data depend on warehouse
        var lims_product_array = [];
        var product_code = [];
        var product_name = [];
        var product_qty = [];
        var product_type = [];

        // array data with selection
        var product_price = [];
        var product_discount = [];
        var tax_rate = [];
        var tax_name = [];
        var tax_method = [];
        var unit_name = [];
        var unit_operator = [];
        var unit_operation_value = [];
        var is_imei = [];

        // temporary array
        var temp_unit_name = [];
        var temp_unit_operator = [];
        var temp_unit_operation_value = [];

        var rowindex;
        var customer_group_rate;
        var row_product_price;
        var role_id = <?php echo json_encode(Auth::user()->role_id) ?>;
        var currency = <?php echo json_encode($currency) ?>;

        var rownumber = $('table.order-list tbody tr:last').index();

        for (rowindex = 0; rowindex <= rownumber; rowindex++) {
            product_price.push(parseFloat($('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-price').val()));
            var total_discount = parseFloat($('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.discount').text());
            var quantity = parseFloat($('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val());
            product_discount.push((total_discount / quantity).toFixed(2));
            tax_rate.push(parseFloat($('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.tax-rate').val()));
            tax_name.push($('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.tax-name').val());
            tax_method.push($('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.tax-method').val());
            temp_unit_name = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.sale-unit').val().split(',');
            unit_name.push($('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.sale-unit').val());

            unit_operator.push($('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.sale-unit-operator').val());
            unit_operation_value.push($('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.sale-unit-operation-value').val());
            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.sale-unit').val(temp_unit_name[0]);
        }

        $('.selectpicker').selectpicker({
            style: 'btn-link',
        });

        $('[data-toggle="tooltip"]').tooltip();

        //assigning value
        $('select[name="customer_id"]').val($('input[name="customer_id_hidden"]').val());
        $('select[name="warehouse_id"]').val($('input[name="warehouse_id_hidden"]').val());
        $('select[name="biller_id"]').val($('input[name="biller_id_hidden"]').val());
        $('select[name="order_tax_rate"]').val($('input[name="order_tax_rate_hidden"]').val());
        $('.selectpicker').selectpicker('refresh');

        $('#item').text($('input[name="item"]').val() + '(' + $('input[name="total_qty"]').val() + ')');
        $('#subtotal').text(parseFloat($('input[name="total_price"]').val()).toFixed(2));
        $('#order_tax').text(parseFloat($('input[name="order_tax"]').val()).toFixed(2));
        $('#grand_total').text(parseFloat($('input[name="grand_total"]').val()).toFixed(2));

        var id = $('select[name="customer_id"]').val();
        $.get('../getcustomergroup/' + id, function (data) {
            customer_group_rate = (data / 100);
        });

        var id = $('select[name="warehouse_id"]').val();
        $.get('../getproduct/' + id, function (data) {
            lims_product_array = [];
            product_code = data[0];
            product_name = data[1];
            product_qty = data[2];
            product_type = data[3];
            product_warehouse_price = data[4];
            is_batch = data[5];
            $.each(product_code, function (index) {
                lims_product_array.push(product_code[index] + ' (' + product_name[index] + ')');
            });
        });
        //isCashRegisterAvailable(id);

        $('select[name="customer_id"]').on('change', function () {
            var id = $(this).val();
            $.get('../getcustomergroup/' + id, function (data) {
                customer_group_rate = (data / 100);
            });
        });

        $('select[name="warehouse_id"]').on('change', function () {
            var id = $(this).val();
            $.get('../getproduct/' + id, function (data) {
                lims_product_array = [];
                product_code = data[0];
                product_name = data[1];
                product_qty = data[2];
                product_type = data[3];
                product_warehouse_price = data[4];
                is_batch = data[5];
                $.each(product_code, function (index) {
                    lims_product_array.push(product_code[index] + ' (' + product_name[index] + ')');
                });
            });

            //isCashRegisterAvailable(id);
        });

        var lims_productcodeSearch = $('#lims_productcodeSearch');

        lims_productcodeSearch.autocomplete({
            source: function (request, response) {
                var matcher = new RegExp(".?" + $.ui.autocomplete.escapeRegex(request.term), "i");
                response($.grep(lims_product_array, function (item) {
                    return matcher.test(item);
                }));
            },
            response: function (event, ui) {
                if (ui.content.length == 1) {
                    var data = ui.content[0].value;
                    $(this).autocomplete("close");
                    productSearch(data);
                };
            },
            select: function (event, ui) {
                var data = ui.item.value;
                productSearch(data);
            }
        });

        //Change quantity
        $("#myTable").on('input', '.qty', function () {
            rowindex = $(this).closest('tr').index();
            if ($(this).val() < 1 && $(this).val() != '') {
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ') .qty').val(1);
                alert("Quantity can't be less than 1");
            }
            calculateRowProductData($(this).val());
        });

        //check batch availability
        $("#myTable").on("change", ".batch-no", function () {
            rowindex = $(this).closest('tr').index();
            var product_id = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-id').val();
            var warehouse_id = $('#warehouse_id').val();
            $.get('../../check-batch-availability/' + product_id + '/' + $(this).val() + '/' + warehouse_id, function (data) {
                if (data['message'] != 'ok') {
                    alert(data['message']);
                    $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.batch-no').val('');
                    $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-batch-id').val('');
                }
                else {
                    $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-batch-id').val(data['product_batch_id']);
                }
            });
        });


        //Delete product
        $("table.order-list tbody").on("click", ".ibtnDel", function (event) {
            rowindex = $(this).closest('tr').index();
            product_price.splice(rowindex, 1);
            product_discount.splice(rowindex, 1);
            tax_rate.splice(rowindex, 1);
            tax_name.splice(rowindex, 1);
            tax_method.splice(rowindex, 1);
            unit_name.splice(rowindex, 1);
            unit_operator.splice(rowindex, 1);
            unit_operation_value.splice(rowindex, 1);
            $(this).closest("tr").remove();
            calculateTotal();
        });

        //Edit product
        $("table.order-list").on("click", ".edit-product", function () {
            rowindex = $(this).closest('tr').index();
            $(".imei-section").remove();
            var imeiNumbers = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.imei-number').val();
            if (imeiNumbers || is_imei[rowindex]) {
                htmlText = '<div class="col-md-12 form-group imei-section"><label>IMEI or Serial Numbers</label><input type="text" name="imei_numbers" value="' + imeiNumbers + '" class="form-control imei_number" placeholder="Type imei or serial numbers and separate them by comma. Example:1001,2001" step="any"></div>';
                $("#editModal .modal-element").append(htmlText);
            }

            var row_product_name = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('td:nth-child(1)').text();
            var row_product_code = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('td:nth-child(2)').text();
            $('#modal_header').text(row_product_name + '(' + row_product_code + ')');

            var qty = $(this).closest('tr').find('.qty').val();
            $('input[name="edit_qty"]').val(qty);

            $('input[name="edit_discount"]').val(parseFloat(product_discount[rowindex]).toFixed(2));

            var tax_name_all = <?php echo json_encode($tax_name_all) ?>;
            pos = tax_name_all.indexOf(tax_name[rowindex]);
            $('select[name="edit_tax_rate"]').val(pos);

            pos = product_code.indexOf(row_product_code);
            if (product_type[pos] == 'standard') {
                unitConversion();
                temp_unit_name = (unit_name[rowindex]).split(',');
                temp_unit_name.pop();
                temp_unit_operator = (unit_operator[rowindex]).split(',');
                temp_unit_operator.pop();
                temp_unit_operation_value = (unit_operation_value[rowindex]).split(',');
                temp_unit_operation_value.pop();
                $('select[name="edit_unit"]').empty();
                $.each(temp_unit_name, function (key, value) {
                    $('select[name="edit_unit"]').append('<option value="' + key + '">' + value + '</option>');
                });
                $("#edit_unit").show();
            }
            else {
                row_product_price = product_price[rowindex];
                $("#edit_unit").hide();
            }
            $('input[name="edit_unit_price"]').val(row_product_price.toFixed(2));
            $('.selectpicker').selectpicker('refresh');
        });

        //Update product
        $('button[name="update_btn"]').on("click", function () {
            var imeiNumbers = $("#editModal input[name=imei_numbers]").val();
            if (imeiNumbers || is_imei[rowindex]) {
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.imei-number').val(imeiNumbers);
            }

            var edit_discount = $('input[name="edit_discount"]').val();
            var edit_qty = $('input[name="edit_qty"]').val();
            var edit_unit_price = $('input[name="edit_unit_price"]').val();

            if (parseFloat(edit_discount) > parseFloat(edit_unit_price)) {
                alert('Invalid Discount Input!');
                return;
            }

            if (edit_qty < 1) {
                $('input[name="edit_qty"]').val(1);
                edit_qty = 1;
                alert("Quantity can't be less than 1");
            }

            var tax_rate_all = <?php echo json_encode($tax_rate_all) ?>;
            tax_rate[rowindex] = parseFloat(tax_rate_all[$('select[name="edit_tax_rate"]').val()]);
            tax_name[rowindex] = $('select[name="edit_tax_rate"] option:selected').text();
            if (product_type[pos] == 'standard') {
                var row_unit_operator = unit_operator[rowindex].slice(0, unit_operator[rowindex].indexOf(","));
                var row_unit_operation_value = unit_operation_value[rowindex].slice(0, unit_operation_value[rowindex].indexOf(","));
                if (row_unit_operator == '*') {
                    product_price[rowindex] = $('input[name="edit_unit_price"]').val() / row_unit_operation_value;
                } else {
                    product_price[rowindex] = $('input[name="edit_unit_price"]').val() * row_unit_operation_value;
                }
                var position = $('select[name="edit_unit"]').val();
                var temp_operator = temp_unit_operator[position];
                var temp_operation_value = temp_unit_operation_value[position];
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.sale-unit').val(temp_unit_name[position]);
                temp_unit_name.splice(position, 1);
                temp_unit_operator.splice(position, 1);
                temp_unit_operation_value.splice(position, 1);

                temp_unit_name.unshift($('select[name="edit_unit"] option:selected').text());
                temp_unit_operator.unshift(temp_operator);
                temp_unit_operation_value.unshift(temp_operation_value);

                unit_name[rowindex] = temp_unit_name.toString() + ',';
                unit_operator[rowindex] = temp_unit_operator.toString() + ',';
                unit_operation_value[rowindex] = temp_unit_operation_value.toString() + ',';
            }
            else
                product_price[rowindex] = $('input[name="edit_unit_price"]').val();
            product_discount[rowindex] = $('input[name="edit_discount"]').val();
            $('#editModal').modal('hide');
            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val(edit_qty);
            calculateRowProductData(edit_qty);
        });

        $('select[name="order_tax_rate"]').on("change", function () {
            calculateGrandTotal();
        });

        function isCashRegisterAvailable(warehouse_id) {
            $.ajax({
                url: '../../cash-register/check-availability/' + warehouse_id,
                type: "GET",
                success: function (data) {
                    if (data == 'false') {
                        $('#cash-register-modal select[name=warehouse_id]').val(warehouse_id);
                        $('.selectpicker').selectpicker('refresh');
                        if (role_id <= 2) {
                            $("#cash-register-modal .warehouse-section").removeClass('d-none');
                        }
                        else {
                            $("#cash-register-modal .warehouse-section").addClass('d-none');
                        }
                        $("#cash-register-modal").modal('show');
                    }
                }
            });
        }

        function productSearch(data) {
            $.ajax({
                type: 'GET',
                url: '../lims_product_search',
                data: {
                    data: data
                },
                success: function (data) {
                    var flag = 1;
                    $(".product-code").each(function (i) {
                        if ($(this).val() == data[1]) {
                            rowindex = i;
                            var qty = parseFloat($('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ') .qty').val()) + 1;
                            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ') .qty').val(qty);
                            calculateRowProductData(qty);
                            flag = 0;
                        }
                    });
                    $("input[name='product_code_name']").val('');
                    if (flag) {
                        var newRow = $("<tr>");
                        var cols = '';
                        temp_unit_name = (data[6]).split(',');
                        pos = product_code.indexOf(data[1]);
                        cols += '<td>' + data[0] + '<button type="button" class="edit-product btn btn-link" data-toggle="modal" data-target="#editModal"> <i class="dripicons-document-edit"></i></button></td>';
                        cols += '<td>' + data[1] + '</td>';
                        if (is_batch[pos])
                            cols += '<td><input type="text" class="form-control batch-no" required/> <input type="hidden" class="product-batch-id" name="product_batch_id[]"/> </td>';
                        else
                            cols += '<td><input type="text" class="form-control batch-no" disabled/> <input type="hidden" class="product-batch-id" name="product_batch_id[]"/> </td>';
                        cols += '<td><input type="number" class="form-control qty" name="qty[]" value="1" required step="any"/></td>';
                        cols += '<td class="net_unit_price"></td>';
                        cols += '<td class="discount">0.00</td>';
                        cols += '<td class="tax"></td>';
                        cols += '<td class="sub-total"></td>';
                        cols += '<td><button type="button" class="ibtnDel btn btn-md btn-danger">delete</button></td>';
                        cols += '<input type="hidden" class="product-code" name="product_code[]" value="' + data[1] + '"/>';
                        cols += '<input type="hidden" class="product-id" name="product_id[]" value="' + data[9] + '"/>';
                        cols += '<input type="hidden" name="product_variant_id[]" value="' + data[10] + '"/>';
                        cols += '<input type="hidden" class="sale-unit" name="sale_unit[]" value="' + temp_unit_name[0] + '"/>';
                        cols += '<input type="hidden" class="net_unit_price" name="net_unit_price[]" />';
                        cols += '<input type="hidden" class="discount-value" name="discount[]" />';
                        cols += '<input type="hidden" class="tax-rate" name="tax_rate[]" value="' + data[3] + '"/>';
                        cols += '<input type="hidden" class="tax-value" name="tax[]" />';
                        cols += '<input type="hidden" class="subtotal-value" name="subtotal[]" />';
                        cols += '<input type="hidden" class="imei-number" name="imei_number[]" />';

                        newRow.append(cols);
                        $("table.order-list tbody").prepend(newRow);
                        rowindex = newRow.index();
                        pos = product_code.indexOf(data[1]);
                        if (!data[11] && product_warehouse_price[pos]) {
                            product_price.splice(rowindex, 0, parseFloat(product_warehouse_price[pos] * currency['exchange_rate']) + parseFloat(product_warehouse_price[pos] * currency['exchange_rate'] * customer_group_rate));
                        }
                        else {
                            product_price.splice(rowindex, 0, parseFloat(data[2] * currency['exchange_rate']) + parseFloat(data[2] * currency['exchange_rate'] * customer_group_rate));
                        }

                        product_discount.splice(rowindex, 0, '0.00');
                        tax_rate.splice(rowindex, 0, parseFloat(data[3]));
                        tax_name.splice(rowindex, 0, data[4]);
                        tax_method.splice(rowindex, 0, data[5]);
                        unit_name.splice(rowindex, 0, data[6]);
                        unit_operator.splice(rowindex, 0, data[7]);
                        unit_operation_value.splice(rowindex, 0, data[8]);
                        is_imei.splice(rowindex, 0, data[12]);
                        calculateRowProductData(1);
                        if (data[12]) {
                            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.edit-product').click();
                        }
                    }
                }
            });
        }

        function calculateRowProductData(quantity) {
            var row_product_code = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('td:nth-child(2)').text();
            pos = product_code.indexOf(row_product_code);
            if (product_type[pos] == 'standard')
                unitConversion();
            else
                row_product_price = product_price[rowindex];

            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.discount').text((product_discount[rowindex] * quantity).toFixed(2));
            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.discount-value').val((product_discount[rowindex] * quantity).toFixed(2));
            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.tax-rate').val(tax_rate[rowindex].toFixed(2));

            if (tax_method[rowindex] == 1) {
                var net_unit_price = row_product_price - product_discount[rowindex];
                var tax = net_unit_price * quantity * (tax_rate[rowindex] / 100);
                var sub_total = (net_unit_price * quantity) + tax;

                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.net_unit_price').text(net_unit_price.toFixed(2));
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.net_unit_price').val(net_unit_price.toFixed(2));
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.tax').text(tax.toFixed(2));
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.tax-value').val(tax.toFixed(2));
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.sub-total').text(sub_total.toFixed(2));
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.subtotal-value').val(sub_total.toFixed(2));
            } else {
                var sub_total_unit = row_product_price - product_discount[rowindex];
                var net_unit_price = (100 / (100 + tax_rate[rowindex])) * sub_total_unit;
                var tax = (sub_total_unit - net_unit_price) * quantity;
                var sub_total = sub_total_unit * quantity;

                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.net_unit_price').text(net_unit_price.toFixed(2));
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.net_unit_price').val(net_unit_price.toFixed(2));
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.tax').text(tax.toFixed(2));
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.tax-value').val(tax.toFixed(2));
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.sub-total').text(sub_total.toFixed(2));
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.subtotal-value').val(sub_total.toFixed(2));
            }

            calculateTotal();
        }

        function unitConversion() {
            var row_unit_operator = unit_operator[rowindex].slice(0, unit_operator[rowindex].indexOf(","));
            var row_unit_operation_value = unit_operation_value[rowindex].slice(0, unit_operation_value[rowindex].indexOf(","));

            if (row_unit_operator == '*') {
                row_product_price = product_price[rowindex] * row_unit_operation_value;
            } else {
                row_product_price = product_price[rowindex] / row_unit_operation_value;
            }
        }

        function calculateTotal() {
            //Sum of quantity
            var total_qty = 0;
            $(".qty").each(function () {

                if ($(this).val() == '') {
                    total_qty += 0;
                } else {
                    total_qty += parseFloat($(this).val());
                }
            });
            $("#total-qty").text(total_qty);
            $('input[name="total_qty"]').val(total_qty);

            //Sum of discount
            var total_discount = 0;
            $(".discount").each(function () {
                total_discount += parseFloat($(this).text());
            });
            $("#total-discount").text(total_discount.toFixed(2));
            $('input[name="total_discount"]').val(total_discount.toFixed(2));

            //Sum of tax
            var total_tax = 0;
            $(".tax").each(function () {
                total_tax += parseFloat($(this).text());
            });
            $("#total-tax").text(total_tax.toFixed(2));
            $('input[name="total_tax"]').val(total_tax.toFixed(2));

            //Sum of subtotal
            var total = 0;
            $(".sub-total").each(function () {
                total += parseFloat($(this).text());
            });
            $("#total").text(total.toFixed(2));
            $('input[name="total_price"]').val(total.toFixed(2));

            calculateGrandTotal();
        }

        function calculateGrandTotal() {

            var item = $('table.order-list tbody tr:last').index();

            var total_qty = parseFloat($('#total-qty').text());
            var subtotal = parseFloat($('#total').text());
            var order_tax = parseFloat($('select[name="order_tax_rate"]').val());
            item = ++item + '(' + total_qty + ')';
            order_tax = subtotal * (order_tax / 100);
            var grand_total = subtotal + order_tax;

            $('#item').text(item);
            $('input[name="item"]').val($('table.order-list tbody tr:last').index() + 1);
            $('#subtotal').text(subtotal.toFixed(2));
            $('#order_tax').text(order_tax.toFixed(2));
            $('input[name="order_tax"]').val(order_tax.toFixed(2));
            $('#grand_total').text(grand_total.toFixed(2));
            $('input[name="grand_total"]').val(grand_total.toFixed(2));
        }

        $(window).keydown(function (e) {
            if (e.which == 13) {
                var $targ = $(e.target);
                if (!$targ.is("textarea") && !$targ.is(":button,:submit")) {
                    var focusNext = false;
                    $(this).find(":input:visible:not([disabled],[readonly]), a").each(function () {
                        if (this === e.target) {
                            focusNext = true;
                        }
                        else if (focusNext) {
                            $(this).focus();
                            return false;
                        }
                    });
                    return false;
                }
            }
        });

        $('#payment-form').on('submit', function (e) {
            var rownumber = $('table.order-list tbody tr:last').index();
            if (rownumber < 0) {
                alert("Please insert product to order table!")
                e.preventDefault();
            }
        });
    </script>
@endpush