@extends('layout.main') @section('content')
    @if(session()->has('not_permitted'))
        <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
    @endif
<style>
    .card {
        border-radius: 16px;
        border: none;
        box-shadow: 0 1px 3px rgba(0,0,0,0.12), 0 1px 2px rgba(0,0,0,0.24);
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
    .card-body {
        padding: 2rem;
    }

    .form-group label {
        font-weight: 600;
        color: #64748b;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.025em;
        margin-bottom: 0.5rem;
    }
    .form-control {
        border-radius: 8px;
        border: 1px solid #e2e8f0;
        padding: 0.6rem 1rem;
        transition: all 0.2s;
        height: auto;
    }
    .form-control:focus {
        border-color: #4f46e5;
        box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
    }

    /* Product Search Styling */
    .search-box {
        position: relative;
        background: #f8fafc;
        border-radius: 12px;
        padding: 1.5rem;
        border: 2px dashed #e2e8f0;
        transition: all 0.3s;
    }
    .search-box:hover {
        border-color: #4f46e5;
        background: #f5f3ff;
    }
    .search-box .input-group-text {
        background: transparent;
        border: none;
        color: #64748b;
    }
    .search-box input {
        border: none !important;
        background: transparent !important;
        font-size: 1.1rem;
        font-weight: 500;
        box-shadow: none !important;
    }

    /* Table Styling */
    .order-list {
        border-collapse: separate;
        border-spacing: 0;
    }
    .order-list thead th {
        background-color: #f8fafc;
        color: #64748b;
        font-weight: 600;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.05em;
        padding: 1rem;
        border: none;
    }
    .order-list tbody td {
        padding: 1rem;
        vertical-align: middle;
        border-bottom: 1px solid #f1f5f9;
        color: #1e293b;
    }

    /* Totals Bar */
    .totals-bar {
        background: #1e293b;
        color: white;
        padding: 1.25rem 2rem;
        border-radius: 12px;
        margin-top: 2rem;
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
    }
    .total-item {
        margin: 0.5rem 1rem;
    }
    .total-item .label {
        color: #94a3b8;
        font-size: 0.7rem;
        text-transform: uppercase;
        font-weight: 700;
        display: block;
        margin-bottom: 0.25rem;
    }
    .total-item .value {
        font-size: 1.1rem;
        font-weight: 700;
    }
    .total-item.grand-total .value {
        font-size: 1.5rem;
        color: #10b981;
    }

    .btn-primary {
        background: #4f46e5;
        border: none;
        padding: 0.75rem 2rem;
        font-weight: 600;
        border-radius: 10px;
        transition: all 0.2s;
    }
    .btn-primary:hover {
        background: #4338ca;
        transform: translateY(-1px);
    }
</style>

<section class="forms">
    <div class="container-fluid">
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h4><i class="dripicons-plus mr-2"></i> Add Sale</h4>
                    </div>
                    <div class="card-body">
                        <p class="text-muted small mb-4 italic">The field labels marked with * are required input fields.</p>
                        
                        {!! Form::open(['route' => 'sales.store', 'method' => 'post', 'files' => true, 'class' => 'payment-form']) !!}
                        <div class="row">
                            <div class="col-md-12">
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Reference No</label>
                                            <input type="text" name="reference_no" class="form-control" placeholder="Leave empty for auto-generation" />
                                            @if($errors->has('reference_no'))
                                                <span class="text-danger small"><strong>{{ $errors->first('reference_no') }}</strong></span>
                                            @endif
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Customer *</label>
                                            @php
                                                $deposit = [];
                                                $points = [];
                                            @endphp
                                            <select required name="customer_id" id="customer_id" class="selectpicker form-control" data-live-search="true" data-live-search-style="contains" title="Select customer...">
                                                @foreach($lims_customer_list as $customer)
                                                    @php
                                                        $deposit[$customer->id] = $customer->deposit - $customer->expense;
                                                        $points[$customer->id] = $customer->points;
                                                    @endphp
                                                    <option value="{{$customer->id}}">{{$customer->name . ' (' . $customer->phone_number . ')'}}</option>
                                                @endforeach
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Warehouse *</label>
                                            <select required name="warehouse_id" id="warehouse_id" class="selectpicker form-control" data-live-search="true" data-live-search-style="begins" title="Select warehouse...">
                                                @foreach($lims_warehouse_list as $warehouse)
                                                    <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                                                @endforeach
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-md-4 mt-2">
                                        <div class="form-group">
                                            <label>Biller *</label>
                                            <select required name="biller_id" class="selectpicker form-control" data-live-search="true" data-live-search-style="begins" title="Select Biller...">
                                                @foreach($lims_biller_list as $biller)
                                                    <option value="{{$biller->id}}">{{$biller->name . ' (' . $biller->company_name . ')'}}</option>
                                                @endforeach
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-md-4 mt-2">
                                        <div class="form-group">
                                            <label>Bill Date *</label>
                                            <input type="text" name="bill_date" class="form-control date" value="{{ date('Y-m-d') }}" required />
                                        </div>
                                    </div>
                                </div>

                                <div class="row mt-4">
                                    <div class="col-md-12">
                                        <div class="search-box">
                                            <div class="input-group">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text"><i class="fa fa-barcode fa-lg"></i></span>
                                                </div>
                                                <input type="text" name="product_code_name" id="lims_productcodeSearch" placeholder="Scan barcode or type product name/code..." class="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="row mt-5">
                                    <div class="col-md-12">
                                        <div class="d-flex justify-content-between align-items-center mb-3">
                                            <h5 class="font-weight-bold mb-0 text-dark">Order Items</h5>
                                            <span class="badge badge-soft-primary px-3 py-2 rounded-pill">Mandatory Selection</span>
                                        </div>
                                        <div class="table-responsive">
                                            <table id="myTable" class="table order-list">
                                                <thead>
                                                    <tr>
                                                        <th>Name</th>
                                                        <th>Code</th>
                                                        <th>Quantity</th>
                                                        <th>Batch No</th>
                                                        <th>Expiry</th>
                                                        <th>Net Price</th>
                                                        <th>Discount</th>
                                                        <th>Tax</th>
                                                        <th>Subtotal</th>
                                                        <th class="text-right"><i class="dripicons-trash text-danger"></i></th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                </tbody>
                                                <tfoot class="tfoot active bg-light">
                                                    <th colspan="2">Total</th>
                                                    <th id="total-qty">0</th>
                                                    <th></th>
                                                    <th></th>
                                                    <th></th>
                                                    <th id="total-discount">0.00</th>
                                                    <th id="total-tax">0.00</th>
                                                    <th id="total" class="font-weight-bold">0.00</th>
                                                    <th></th>
                                                </tfoot>
                                            </table>
                                        </div>
                                    </div>
                                </div>
                                    <div class="row">
                                        <div class="col-md-2">
                                            <div class="form-group">
                                                <input type="hidden" name="total_qty" />
                                            </div>
                                        </div>
                                        <div class="col-md-2">
                                            <div class="form-group">
                                                <input type="hidden" name="total_discount" />
                                            </div>
                                        </div>
                                        <div class="col-md-2">
                                            <div class="form-group">
                                                <input type="hidden" name="total_tax" />
                                            </div>
                                        </div>
                                        <div class="col-md-2">
                                            <div class="form-group">
                                                <input type="hidden" name="total_price" />
                                            </div>
                                        </div>
                                        <div class="col-md-2">
                                            <div class="form-group">
                                                <input type="hidden" name="item" />
                                                <input type="hidden" name="order_tax" />
                                            </div>
                                        </div>
                                        <div class="col-md-2">
                                            <div class="form-group">
                                                <input type="hidden" name="grand_total" />
                                                <input type="hidden" name="used_points" />
                                                <input type="hidden" name="pos" value="0" />
                                                <input type="hidden" name="coupon_active" value="0" />
                                            </div>
                                        </div>
                                    </div>

                                <div class="row mt-4">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Order Tax</label>
                                            <select class="form-control" name="order_tax_rate">
                                                <option value="0">No Tax</option>
                                                @foreach($lims_tax_list as $tax)
                                                    <option value="{{$tax->rate}}">{{$tax->name}}</option>
                                                @endforeach
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Order Discount</label>
                                            <input type="number" name="order_discount" class="form-control" step="any" placeholder="0.00" />
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Shipping Cost</label>
                                            <div class="input-group">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text bg-white">₹</span>
                                                </div>
                                                <input type="number" name="shipping_cost" class="form-control" step="any" placeholder="0.00" />
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="row mt-3">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Attach Document</label>
                                            <input type="file" name="document" class="form-control" />
                                            @if($errors->has('extension'))
                                                <span class="text-danger small"><strong>{{ $errors->first('extension') }}</strong></span>
                                            @endif
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Sale Status *</label>
                                            <select name="sale_status" class="form-control selectpicker">
                                                <option value="1">Completed</option>
                                                <option value="2">Pending</option>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Payment Status *</label>
                                            <select name="payment_status" class="form-control selectpicker">
                                                <option value="1">Pending</option>
                                                <option value="2">Due</option>
                                                <option value="3">Partial</option>
                                                <option value="4">Paid</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>


                                <div id="payment" class="mt-4 p-4 border rounded-lg bg-light">
                                    <h5 class="font-weight-bold text-dark mb-4 border-bottom pb-2">Payment Details</h5>
                                    <div id="payment-rows-container">
                                        <div class="payment-row mb-3 pb-3 border-bottom border-light" data-row="0">
                                            <div class="row">
                                                <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label>Paid By</label>
                                                        <select name="paid_by_id[]" class="form-control paid-by-id selectpicker">
                                                            <option value="1">Cash</option>
                                                            <option value="8">UPI</option>
                                                            <option value="2">Gift Card</option>
                                                            <option value="3">Credit Card</option>
                                                            <option value="4">Cheque</option>
                                                            <option value="5">Paypal</option>
                                                            <option value="6">Deposit</option>
                                                            @if($lims_reward_point_setting_data->is_active)
                                                                <option value="7">Points</option>
                                                            @endif
                                                        </select>
                                                    </div>
                                                </div>
                                                <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label>Account</label>
                                                        <select name="account_id[]" class="form-control account-id selectpicker">
                                                            @foreach($lims_account_list as $account)
                                                                <option value="{{$account->id}}" {{ $account->is_default ? 'selected' : '' }}>{{$account->name}}</option>
                                                            @endforeach
                                                        </select>
                                                    </div>
                                                </div>
                                                <div class="col-md-2">
                                                    <div class="form-group">
                                                        <label>Received *</label>
                                                        <input type="number" name="paying_amount[]" class="form-control paying-amount" step="any" placeholder="0.00" />
                                                    </div>
                                                </div>
                                                <div class="col-md-2">
                                                    <div class="form-group">
                                                        <label>Paying *</label>
                                                        <input type="number" name="paid_amount[]" class="form-control paid-amount" step="any" placeholder="0.00" />
                                                    </div>
                                                </div>
                                                <div class="col-md-2 text-right">
                                                    <div class="form-group">
                                                        <label>Change</label>
                                                        <div class="h5 font-weight-bold text-success mt-1">₹ <span class="change-text">0.00</span></div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="d-flex justify-content-between align-items-center mt-3">
                                        <button type="button" id="add-payment-btn" class="btn btn-outline-primary rounded-pill font-weight-bold px-4"><i class="fa fa-plus mr-1"></i> Add More</button>
                                        <div class="text-right">
                                            <span class="text-muted small text-uppercase font-weight-bold mr-2">Total Change:</span>
                                            <span class="h4 font-weight-bold text-dark">₹ <span id="change">0.00</span></span>
                                        </div>
                                    </div>

                                    <div class="row mt-4" id="gift-card" style="display:none;">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label>Gift Card *</label>
                                                <select id="gift_card_id" name="gift_card_id" class="selectpicker form-control" data-live-search="true" title="Select Gift Card..."></select>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row mt-2" id="cheque" style="display:none;">
                                        <div class="col-md-12">
                                            <div class="form-group">
                                                <label>Cheque Number *</label>
                                                <input type="text" name="cheque_no" class="form-control" placeholder="Enter cheque reference number">
                                            </div>
                                        </div>
                                    </div>
                                    <div class="form-group mt-3">
                                        <label>Payment Note</label>
                                        <textarea rows="3" class="form-control" name="payment_note" placeholder="Add any specific details about this payment..."></textarea>
                                    </div>
                                </div>

                                <div class="row mt-4">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Sale Note</label>
                                            <textarea rows="5" class="form-control" name="sale_note" placeholder="General sale notes..."></textarea>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Stickering Details</label>
                                            <textarea rows="5" class="form-control" name="staff_note" placeholder="Special instructions for staff..."></textarea>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Delivery Date</label>
                                            <input type="text" name="delivery_date" class="form-control date" placeholder="Pick target delivery date">
                                        </div>
                                    </div>
                                </div>

                                <div class="form-group mt-5">
                                    <button type="submit" class="btn btn-primary btn-lg px-5 shadow-lg" id="submit-button">
                                        <i class="fa fa-check mr-2"></i> Confirm and Save Sale
                                    </button>
                                </div>

                                <div class="hidden-inputs">
                                    <input type="hidden" name="total_qty" />
                                    <input type="hidden" name="total_discount" />
                                    <input type="hidden" name="total_tax" />
                                    <input type="hidden" name="total_price" />
                                    <input type="hidden" name="item" />
                                    <input type="hidden" name="order_tax" />
                                    <input type="hidden" name="grand_total" />
                                    <input type="hidden" name="used_points" />
                                    <input type="hidden" name="pos" value="0" />
                                    <input type="hidden" name="coupon_active" value="0" />
                                </div>
                            </div>
                        </div>
                        {!! Form::close() !!}
                    </div>
                </div>

                <div class="totals-bar">
                    <div class="total-item">
                        <span class="label">Items</span>
                        <span class="value" id="item">0.00</span>
                    </div>
                    <div class="total-item">
                        <span class="label">Subtotal</span>
                        <span class="value">₹ <span id="subtotal">0.00</span></span>
                    </div>
                    <div class="total-item">
                        <span class="label">Order Tax</span>
                        <span class="value">₹ <span id="order_tax">0.00</span></span>
                    </div>
                    <div class="total-item">
                        <span class="label">Discount</span>
                        <span class="value">₹ <span id="order_discount">0.00</span></span>
                    </div>
                    <div class="total-item">
                        <span class="label">Shipping</span>
                        <span class="value">₹ <span id="shipping_cost">0.00</span></span>
                    </div>
                    <div class="total-item grand-total">
                        <span class="label text-emerald-400">Grand Total</span>
                        <span class="value">₹ <span id="grand_total">0.00</span></span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
            </div>
        </div>
    </div>
</section>


        <div id="editModal" tabindex="-1" role="dialog" aria-labelledby="editModalLabel" aria-hidden="true" class="modal fade">
            <div role="document" class="modal-dialog modal-lg">
                <div class="modal-content border-0 shadow-lg rounded-xl">
                    <div class="modal-header bg-light border-bottom-0 p-4">
                        <h5 id="modal_header" class="modal-title font-weight-bold text-dark"></h5>
                        <button type="button" data-dismiss="modal" aria-label="Close" class="close text-dark opacity-50"><span aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                    </div>
                    <div class="modal-body p-4">
                        <form>
                            <div class="row">
                                <div class="col-md-4 form-group">
                                    <label>Quantity</label>
                                    <input type="number" step="any" name="edit_qty" class="form-control">
                                </div>
                                <div class="col-md-4 form-group">
                                    <label>Unit Discount</label>
                                    <input type="number" name="edit_discount" class="form-control">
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
                                <div class="col-md-4 form-group mt-2">
                                    <label>Tax Rate</label>
                                    <select name="edit_tax_rate" class="form-control selectpicker">
                                        @foreach($tax_name_all as $key => $name)
                                            <option value="{{$key}}">{{$name}}</option>
                                        @endforeach
                                    </select>
                                </div>
                                <div id="edit_unit" class="col-md-4 form-group mt-2">
                                    <label>Product Unit</label>
                                    <select name="edit_unit" class="form-control selectpicker">
                                    </select>
                                </div>
                            </div>
                            <div class="mt-4 text-right">
                                <button type="button" name="update_btn" class="btn btn-primary btn-lg px-5">Update Item</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <div id="cash-register-modal" tabindex="-1" role="dialog" aria-labelledby="cashRegisterLabel" aria-hidden="true" class="modal fade">
            <div role="document" class="modal-dialog">
                <div class="modal-content border-0 shadow-lg rounded-xl">
                    {!! Form::open(['route' => 'cashRegister.store', 'method' => 'post']) !!}
                    <div class="modal-header bg-light border-bottom-0 p-4">
                        <h5 class="modal-title font-weight-bold text-dark">Open Cash Register</h5>
                        <button type="button" data-dismiss="modal" aria-label="Close" class="close text-dark opacity-50"><span aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                    </div>
                    <div class="modal-body p-4">
                        <p class="text-muted small mb-4 italic">Specify the initial cash amount in hand to open the register.</p>
                        <div class="row">
                            <div class="col-md-12 form-group warehouse-section">
                                <label>Warehouse *</label>
                                <select required name="warehouse_id" class="selectpicker form-control" data-live-search="true" title="Select warehouse...">
                                    @foreach($lims_warehouse_list as $warehouse)
                                        <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                                    @endforeach
                                </select>
                            </div>
                            <div class="col-md-12 form-group mt-2">
                                <label>Cash in Hand *</label>
                                <div class="input-group">
                                    <div class="input-group-prepend">
                                        <span class="input-group-text bg-white border-right-0">₹</span>
                                    </div>
                                    <input type="number" name="cash_in_hand" required class="form-control border-left-0" placeholder="0.00">
                                </div>
                            </div>
                        </div>
                        <div class="mt-4">
                            <button type="submit" class="btn btn-primary btn-block btn-lg shadow">Open Register</button>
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

        $("ul#sale").siblings('a').attr('aria-expanded', 'true');
        $("ul#sale").addClass("show");
        $("ul#sale #sale-create-menu").addClass("active");

        var public_key = <?php echo json_encode($lims_pos_setting_data->stripe_public_key) ?>;
        var currency = <?php echo json_encode($currency) ?>;

        $("#payment").hide();
        $(".card-element").hide();
        $("#gift-card").hide();
        $("#cheque").hide();

        // array data depend on warehouse
        var lims_product_array = [];
        var product_code = [];
        var product_name = [];
        var product_qty = [];
        var product_type = [];
        var product_id = [];
        var product_list = [];
        var variant_list = [];
        var qty_list = [];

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
        var gift_card_amount = [];
        var gift_card_expense = [];
        // temporary array
        var temp_unit_name = [];
        var temp_unit_operator = [];
        var temp_unit_operation_value = [];

        var deposit = <?php echo json_encode($deposit) ?>;
        var points = <?php echo json_encode($points) ?>;
        var reward_point_setting = <?php echo json_encode($lims_reward_point_setting_data) ?>;

        var rowindex;
        var customer_group_rate;
        var row_product_price;
        var pos;
        var role_id = <?php echo json_encode(Auth::user()->role_id)?>;

        $('.selectpicker').selectpicker({
            style: 'btn-link',
        });

        $('[data-toggle="tooltip"]').tooltip();

        $('select[name="customer_id"]').on('change', function () {
            var id = $(this).val();
            $.get('getcustomergroup/' + id, function (data) {
                customer_group_rate = (data / 100);
            });
        });

        $('select[name="warehouse_id"]').on('change', function () {
            var id = $(this).val();
            $.get('getproduct/' + id, function (data) {
                lims_product_array = [];
                product_code = data[0];
                product_name = data[1];
                product_qty = data[2];
                product_type = data[3];
                product_id = data[4];
                product_list = data[5];
                qty_list = data[6];
                product_warehouse_price = data[7];
                batch_no = data[8];
                product_batch_id = data[9];
                expired_date = data[10];
                $.each(product_code, function (index) {
                    lims_product_array.push(product_code[index] + ' (' + product_name[index] + ')');
                });
            });

            //isCashRegisterAvailable(id);
        });

        $('#lims_productcodeSearch').on('input', function () {
            var customer_id = $('#customer_id').val();
            var warehouse_id = $('#warehouse_id').val();
            temp_data = $('#lims_productcodeSearch').val();
            if (!customer_id) {
                $('#lims_productcodeSearch').val(temp_data.substring(0, temp_data.length - 1));
                alert('Please select Customer!');
            }
            else if (!warehouse_id) {
                $('#lims_productcodeSearch').val(temp_data.substring(0, temp_data.length - 1));
                alert('Please select Warehouse!');
            }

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
            if ($(this).val() < 0 && $(this).val() != '') {
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ') .qty').val(1);
                alert("Quantity can't be less than 0");
            }
            checkQuantity($(this).val(), true);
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
            edit();
        });

        //Update product
        $('button[name="update_btn"]').on("click", function () {
            if (is_imei[rowindex]) {
                var imeiNumbers = $("#editModal input[name=imei_numbers]").val();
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
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.sale-unit').val(temp_unit_name[0]);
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
            else {
                product_price[rowindex] = $('input[name="edit_unit_price"]').val();
            }
            product_discount[rowindex] = $('input[name="edit_discount"]').val();
            checkQuantity(edit_qty, false);
        });

        $("#myTable").on("change", ".batch-no", function () {
            rowindex = $(this).closest('tr').index();
            var product_id = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-id').val();
            var warehouse_id = $('#warehouse_id').val();
            $.get('../check-batch-availability/' + product_id + '/' + $(this).val() + '/' + warehouse_id, function (data) {
                if (data['message'] != 'ok') {
                    alert(data['message']);
                    $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.batch-no').val('');
                    $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-batch-id').val('');
                    $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.expired-date').text('');
                }
                else {
                    $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-batch-id').val(data['product_batch_id']);
                    $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.expired-date').text(data['expired_date']);
                    code = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-code').val();
                    pos = product_code.indexOf(code);
                    product_qty[pos] = data['qty'];
                }
            });
        });

        function isCashRegisterAvailable(warehouse_id) {
            $.ajax({
                url: '../cash-register/check-availability/' + warehouse_id,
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
                url: 'lims_product_search',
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
                            checkQuantity(String(qty), true);
                            flag = 0;
                        }
                    });
                    $("input[name='product_code_name']").val('');
                    if (flag) {
                        var newRow = $("<tr>");
                        var cols = '';
                        pos = product_code.indexOf(data[1]);
                        temp_unit_name = (data[6]).split(',');
                        cols += '<td>' + data[0] + '<button type="button" class="edit-product btn btn-link" data-toggle="modal" data-target="#editModal"> <i class="dripicons-document-edit"></i></button></td>';
                        cols += '<td>' + data[1] + '</td>';
                        cols += '<td><input type="number" class="form-control qty" name="qty[]" value="1" step="any" required/></td>';
                        if (data[12]) {
                            cols += '<td><input type="text" class="form-control batch-no" value="' + batch_no[pos] + '" required/> <input type="hidden" class="product-batch-id" name="product_batch_id[]" value="' + product_batch_id[pos] + '"/> </td>';
                            cols += '<td class="expired-date">' + expired_date[pos] + '</td>';
                        }
                        else {
                            cols += '<td><input type="text" class="form-control batch-no" disabled/> <input type="hidden" class="product-batch-id" name="product_batch_id[]"/> </td>';
                            cols += '<td class="expired-date">N/A</td>';
                        }

                        cols += '<td class="net_unit_price"></td>';
                        cols += '<td class="discount">0.00</td>';
                        cols += '<td class="tax"></td>';
                        cols += '<td class="sub-total"></td>';
                        cols += '<td><button type="button" class="ibtnDel btn btn-md btn-danger">delete</button></td>';
                        cols += '<input type="hidden" class="product-code" name="product_code[]" value="' + data[1] + '"/>';
                        cols += '<input type="hidden" class="product-id" name="product_id[]" value="' + data[9] + '"/>';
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
                        is_imei.splice(rowindex, 0, data[13]);
                        checkQuantity(1, true);
                        if (data[13]) {
                            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.edit-product').click();
                        }
                    }
                }
            });
        }

        function edit() {
            $(".imei-section").remove();
            if (is_imei[rowindex]) {
                var imeiNumbers = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.imei-number').val();

                htmlText = '<div class="col-md-12 form-group imei-section"><label>IMEI or Serial Numbers</label><input type="text" name="imei_numbers" value="' + imeiNumbers + '" class="form-control imei_number" placeholder="Type imei or serial numbers and separate them by comma. Example:1001,2001" step="any"></div>';
                $("#editModal .modal-element").append(htmlText);
            }

            var row_product_name = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('td:nth-child(1)').text();
            var row_product_code = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('td:nth-child(2)').text();
            $('#modal_header').text(row_product_name + '(' + row_product_code + ')');

            var qty = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val();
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
        }

        function checkQuantity(sale_qty, flag) {
            var row_product_code = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('td:nth-child(2)').text();
            pos = product_code.indexOf(row_product_code);
            if (product_type[pos] == 'standard') {
                var operator = unit_operator[rowindex].split(',');
                var operation_value = unit_operation_value[rowindex].split(',');
                if (operator[0] == '*')
                    total_qty = sale_qty * operation_value[0];
                else if (operator[0] == '/')
                    total_qty = sale_qty / operation_value[0];
                if (total_qty > parseFloat(product_qty[pos])) {
                    alert('Quantity exceeds stock quantity!');
                    if (flag) {
                        sale_qty = sale_qty.substring(0, sale_qty.length - 1);
                        $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val(sale_qty);
                    }
                    else {
                        edit();
                        return;
                    }
                }
            }
            else if (product_type[pos] == 'combo') {
                child_id = product_list[pos].split(',');
                child_qty = qty_list[pos].split(',');
                $(child_id).each(function (index) {
                    var position = product_id.indexOf(parseInt(child_id[index]));
                    if (parseFloat(sale_qty * child_qty[index]) > product_qty[position]) {
                        alert('Quantity exceeds stock quantity!');
                        if (flag) {
                            sale_qty = sale_qty.substring(0, sale_qty.length - 1);
                            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val(sale_qty);
                        }
                        else {
                            edit();
                            flag = true;
                            return false;
                        }
                    }
                });
            }

            if (!flag) {
                $('#editModal').modal('hide');
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val(sale_qty);
            }
            calculateRowProductData(sale_qty);
        }

        function calculateRowProductData(quantity) {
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
            var order_discount = parseFloat($('input[name="order_discount"]').val());
            var shipping_cost = parseFloat($('input[name="shipping_cost"]').val());

            if (!order_discount)
                order_discount = 0.00;
            if (!shipping_cost)
                shipping_cost = 0.00;

            item = ++item + '(' + total_qty + ')';
            order_tax = (subtotal - order_discount) * (order_tax / 100);
            var grand_total = (subtotal + order_tax + shipping_cost) - order_discount;

            $('#item').text(item);
            $('input[name="item"]').val($('table.order-list tbody tr:last').index() + 1);
            $('#subtotal').text(subtotal.toFixed(2));
            $('#order_tax').text(order_tax.toFixed(2));
            $('input[name="order_tax"]').val(order_tax.toFixed(2));
            $('#order_discount').text(order_discount.toFixed(2));
            $('#shipping_cost').text(shipping_cost.toFixed(2));
            $('#grand_total').text(grand_total.toFixed(2));
            if ($('select[name="payment_status"]').val() == 4) {
                var firstRow = $("#payment-rows-container .payment-row:first");
                firstRow.find(".paying-amount").val(grand_total.toFixed(2));
                firstRow.find(".paid-amount").val(grand_total.toFixed(2));
                firstRow.find(".change-text").text('0.00');
            }
            $('input[name="grand_total"]').val(grand_total.toFixed(2));
        }

        $('input[name="order_discount"]').on("input", function () {
            calculateGrandTotal();
        });

        $('input[name="shipping_cost"]').on("input", function () {
            calculateGrandTotal();
        });

        $('select[name="order_tax_rate"]').on("change", function () {
            calculateGrandTotal();
        });

        $('select[name="payment_status"]').on("change", function () {
            var payment_status = $(this).val();
            if (payment_status == 3 || payment_status == 4) {
                $(".paid-amount").prop('disabled', false);
                $("#payment").show();
                $(".paying-amount").prop('required', true);
                $(".paid-amount").prop('required', true);
                if (payment_status == 4) {
                    var firstRow = $("#payment-rows-container .payment-row:first");
                    var grand_total = $('input[name="grand_total"]').val();
                    firstRow.find(".paying-amount").val(grand_total);
                    firstRow.find(".paid-amount").val(grand_total).prop('disabled', true);
                    firstRow.find(".change-text").text('0.00');
                }
            }
            else {
                $(".paying-amount").prop('required', false).val('');
                $(".paid-amount").prop('required', false).val('');
                $("#payment").hide();
            }
        });

        $('select[name="paid_by_id"]').on("change", function () {
            var id = $(this).val();
            $(".payment-form").off("submit");
            $('input[name="cheque_no"]').attr('required', false);
            $('select[name="gift_card_id"]').attr('required', false);
            if (id == 2) {
                $("#gift-card").show();
                $.ajax({
                    url: 'get_gift_card',
                    type: "GET",
                    dataType: "json",
                    success: function (data) {
                        $('select[name="gift_card_id"]').empty();
                        $.each(data, function (index) {
                            gift_card_amount[data[index]['id']] = data[index]['amount'];
                            gift_card_expense[data[index]['id']] = data[index]['expense'];
                            $('select[name="gift_card_id"]').append('<option value="' + data[index]['id'] + '">' + data[index]['card_no'] + '</option>');
                        });
                        $('.selectpicker').selectpicker('refresh');
                    }
                });
                $(".card-element").hide();
                $("#cheque").hide();
                $('select[name="gift_card_id"]').attr('required', true);
            }
            else if (id == 3) {
                $.getScript("../public/vendor/stripe/checkout.js");
                $(".card-element").show();
                $("#gift-card").hide();
                $("#cheque").hide();
            }
            else if (id == 4) {
                $("#cheque").show();
                $("#gift-card").hide();
                $(".card-element").hide();
                $('input[name="cheque_no"]').attr('required', true);
            }
            else {
                $("#gift-card").hide();
                $(".card-element").hide();
                $("#cheque").hide();
                if (id == 6) {
                    if ($('input[name="paid_amount"]').val() > deposit[$('#customer_id').val()]) {
                        alert('Amount exceeds customer deposit! Customer deposit : ' + deposit[$('#customer_id').val()]);
                    }
                }
                else if (id == 7) {
                    pointCalculation();
                }
            }
        });

        function pointCalculation() {
            paid_amount = $('input[name=paid_amount]').val();
            required_point = Math.ceil(paid_amount / reward_point_setting['per_point_amount']);
            if (required_point > points[$('#customer_id').val()]) {
                alert('Customer does not have sufficient points. Available points: ' + points[$('#customer_id').val()]);
            }
            else {
                $("input[name=used_points]").val(required_point);
            }
        }

        $('select[name="gift_card_id"]').on("change", function () {
            var balance = gift_card_amount[$(this).val()] - gift_card_expense[$(this).val()];
            if ($('input[name="paid_amount"]').val() > balance) {
                alert('Amount exceeds card balance! Gift Card balance: ' + balance);
            }
        });

        $(document).on("input", ".paid-amount", function () {
            var $row = $(this).closest('.payment-row');
            var received = parseFloat($row.find('.paying-amount').val()) || 0;
            var paying = parseFloat($(this).val()) || 0;
            
            if (paying > received) {
                alert('Paying amount cannot be bigger than received amount');
                $(this).val(received.toFixed(2));
                paying = received;
            }
            
            var change = received - paying;
            $row.find(".change-text").text(change.toFixed(2));
            calculateTotalPaid();
        });

        $(document).on("input", ".paying-amount", function () {
            var $row = $(this).closest('.payment-row');
            var received = parseFloat($(this).val()) || 0;
            $row.find(".paid-amount").val(received.toFixed(2));
            $row.find(".change-text").text('0.00');
            calculateTotalPaid();
        });

        $(document).on("change", ".paid-by-id", function () {
            var id = $(this).val();
            var $row = $(this).closest('.payment-row');
            if (id == '8') { // UPI
                $row.find('.account-id').val('4');
                $row.find('.account-id').selectpicker('refresh');
            }
        });

        $("#add-payment-btn").on("click", function () {
            var $container = $("#payment-rows-container");
            var $lastRow = $container.find(".payment-row:last");
            var previousChange = parseFloat($lastRow.find(".change-text").text()) || 0;
            
            var row_id = $container.find(".payment-row").length;
            var $new_row = $container.find(".payment-row:first").clone();
            
            $new_row.attr("data-row", row_id);
            $new_row.find("input").val("");
            
            if (previousChange > 0) {
                $new_row.find(".paying-amount").val(previousChange.toFixed(2));
                $new_row.find(".paid-amount").val(previousChange.toFixed(2));
            }
            
            $new_row.find(".change-text").text("0.00");
            
            // Handle selectpicker cloning
            $new_row.find(".bootstrap-select").replaceWith(function() { return $(this).find("select"); });
            
            $new_row.append('<div class="col-md-1 mt-4"><button type="button" class="btn btn-danger btn-sm remove-payment-row"><i class="fa fa-times"></i></button></div>');
            $container.append($new_row);
            $new_row.find('.selectpicker').selectpicker('refresh');
            calculateTotalPaid();
        });

        $(document).on("click", ".remove-payment-row", function () {
            $(this).closest(".payment-row").remove();
            calculateTotalPaid();
        });

        function calculateTotalPaid() {
            var total_paid = 0;
            $(".paid-amount").each(function() {
                total_paid += parseFloat($(this).val()) || 0;
            });
            // Update UI totals if necessary - in Add Sale, grand_total is calculated in calculateGrandTotal()
            // We should ensure final submission uses the sum. 
            // The controller already handles the sum of paid_amount[] array.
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
        $(document).ready(function () {
            $("input[name='bill_date'], input[name='delivery_date']").datepicker({
                format: "yyyy-mm-dd",
                autoclose: true,
                todayHighlight: true
            });
        });

        $(document).on('submit', '.payment-form', function (e) {
            var rownumber = $('table.order-list tbody tr:last').index();
            if (rownumber < 0) {
                alert("Please insert product to order table!")
                e.preventDefault();
            }
            else if (parseFloat($("#paying-amount").val()) < parseFloat($("#paid-amount").val())) {
                alert('Paying amount cannot be bigger than recieved amount');
                e.preventDefault();
            }
            else if ($('select[name="payment_status"]').val() == 3 && parseFloat($("#paid-amount").val()) == parseFloat($('input[name="grand_total"]').val())) {
                alert('Paying amount equals to grand total! Please change payment status.');
                e.preventDefault();
            }
            else {
                $("#paid-amount").prop('disabled', false);
                $(".batch-no").prop('disabled', false);
            }
        });
    </script>
    <script type="text/javascript" src="https://js.stripe.com/v3/"></script>
@endpush