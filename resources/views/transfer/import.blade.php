@extends('layout.main') @section('content')
@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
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

    .import-guidelines {
        background: #f5f3ff;
        border-left: 5px solid #4f46e5;
        padding: 1.5rem;
        border-radius: 16px;
        margin-bottom: 2.5rem;
        box-shadow: inset 0 2px 4px 0 rgba(79, 70, 229, 0.03);
    }
    .import-guidelines p {
        margin-bottom: 0;
        color: #4338ca;
        font-weight: 500;
        font-size: 0.95rem;
        line-height: 1.6;
    }
    .import-guidelines code {
        background: #eef2ff;
        color: #4f46e5;
        padding: 0.2rem 0.5rem;
        border-radius: 6px;
        font-weight: 700;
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

    .btn-outline-primary {
        color: #4f46e5;
        border: 2px solid #e0e7ff;
        padding: 1rem 2rem;
        font-weight: 700;
        border-radius: 14px;
        background: white;
        transition: all 0.2s;
    }
    .btn-outline-primary:hover {
        background: #f5f3ff;
        border-color: #4f46e5;
        color: #4338ca;
    }
</style>


<div class="side-navbar-wrapper">
    <section class="forms">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-12">
                    <div class="card">
                        <div class="card-header">
                            <h4><i class="dripicons-download mr-2"></i> Import Transfer</h4>
                        </div>
                        <div class="card-body">
                            <div class="import-guidelines">
                                <p><strong><i class="fa fa-info-circle mr-1"></i> Guidelines:</strong> The correct column order is <code>(product_code, quantity, product_unit, product_cost, tax_name)</code>. All columns are mandatory for successful processing.</p>
                            </div>

                            <p class="text-muted small italic mb-4">The field labels marked with * are required input fields.</p>
                            
                            {!! Form::open(['route' => 'transfer.import', 'method' => 'post', 'files' => true, 'id' => 'transfer-form']) !!}
                            <div class="row">
                                <div class="col-md-12">
                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label>From Warehouse *</label>
                                                <select required name="from_warehouse_id" class="selectpicker form-control" data-live-search="true" data-live-search-style="contains" title="Select warehouse...">
                                                    @foreach($lims_warehouse_list as $warehouse)
                                                    <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                                                    @endforeach
                                                </select>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label>To Warehouse *</label>
                                                <select required name="to_warehouse_id" class="selectpicker form-control" data-live-search="true" data-live-search-style="contains" title="Select warehouse...">
                                                    @foreach($lims_warehouse_list as $warehouse)
                                                    <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                                                    @endforeach
                                                </select>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label>Status</label>
                                                <select name="status" class="form-control selectpicker">
                                                    <option value="1">Completed</option>
                                                    <option value="2">Pending</option>
                                                    <option value="3">Sent</option>
                                                </select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row mt-4">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label>Upload CSV File *</label>
                                                <div class="custom-file">
                                                    <input type="file" name="file" class="form-control" required />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="d-block">&nbsp;</label>
                                                <a href="../public/sample_file/sample_transfer_products.csv" class="btn btn-outline-primary btn-block btn-lg">
                                                    <i class="dripicons-download mr-1"></i> Download Sample File
                                                </a>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row mt-4">
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label>Shipping Cost</label>
                                                <div class="input-group">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text">₹</span>
                                                    </div>
                                                    <input type="number" name="shipping_cost" class="form-control" step="any" placeholder="0.00" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label>Attach Document</label>
                                                <div class="custom-file">
                                                    <input type="file" name="document" class="form-control" />
                                                </div>
                                                <small class="text-muted">JPG, PNG, PDF, CSV, DOCX, XLSX (Max 2MB)</small>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row mt-3">
                                        <div class="col-md-12">
                                            <div class="form-group">
                                                <label>Note</label>
                                                <textarea rows="5" class="form-control" name="note" placeholder="Add any internal notes here..."></textarea>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="form-group mt-4">
                                        <button type="submit" class="btn btn-primary btn-lg px-5" id="submit-button">
                                            <i class="fa fa-check mr-2"></i> Import Transfer
                                        </button>
                                    </div>

                                    <div class="hidden-inputs">
                                        <input type="hidden" name="total_qty" value="0" />
                                        <input type="hidden" name="total_tax" value="0" />
                                        <input type="hidden" name="total_cost" value="0" />
                                        <input type="hidden" name="item" value="0" />
                                        <input type="hidden" name="grand_total" value="0" />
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
    $("ul#transfer").siblings('a').attr('aria-expanded','true');
    $("ul#transfer").addClass("show");
    $("ul#transfer #transfer-import-menu").addClass("active");
// array data depend on warehouse
var lims_product_array = [];
var product_code = [];
var product_name = [];
var product_qty = [];

// array data with selection
var product_cost = [];
var tax_rate = [];
var tax_name = [];
var tax_method = [];
var unit_name = [];
var unit_operator = [];
var unit_operation_value = [];

// temporary array
var temp_unit_name = [];
var temp_unit_operator = [];
var temp_unit_operation_value = [];

var rowindex;
var row_product_cost;

$('.selectpicker').selectpicker({
    style: 'btn-link',
});

$('[data-toggle="tooltip"]').tooltip();

$('#transfer-form').on('submit',function(e){
    if($('select[name="from_warehouse_id"]').val() == $('select[name="to_warehouse_id"]').val()){
        alert('Both Warehouse can not be same!');
        e.preventDefault();
    }
});
</script>
@endpush
