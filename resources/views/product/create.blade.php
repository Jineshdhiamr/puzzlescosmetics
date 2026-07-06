@extends('layout.main')

@section('content')
<style>
    .form-container-premium {
        background: white;
        padding: 2.5rem;
        border-radius: 1.5rem;
        box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05);
        border: 1px solid #f1f5f9;
        margin-bottom: 2rem;
    }
    .form-header-premium {
        background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
        padding: 1.5rem 2rem;
        border-radius: 1.25rem;
        color: white;
        margin-bottom: 2.5rem;
        box-shadow: 0 10px 20px -5px rgba(59, 130, 246, 0.3);
    }
    .form-header-premium h4 {
        margin: 0;
        font-weight: 800;
        display: flex;
        align-items: center;
        gap: 0.75rem;
        font-size: 1.5rem;
    }
    .form-header-premium p {
        margin: 0.5rem 0 0 0;
        opacity: 0.9;
        font-weight: 500;
    }
    .form-section-title {
        font-weight: 800;
        color: #1e293b;
        margin: 2rem 0 1.5rem 0;
        display: flex;
        align-items: center;
        gap: 0.5rem;
        font-size: 1.1rem;
        border-bottom: 2px solid #f1f5f9;
        padding-bottom: 0.75rem;
    }
    .form-section-title i {
        color: #3b82f6;
    }
    .form-control {
        border-radius: 0.75rem;
        border: 1.5px solid #e2e8f0;
        padding: 0.75rem 1rem;
        height: auto;
        font-weight: 500;
        color: #1e293b;
        transition: all 0.2s ease;
    }
    .form-control:focus {
        border-color: #3b82f6;
        box-shadow: 0 0 0 4px rgba(59, 130, 246, 0.1);
    }
    label {
        font-weight: 700;
        color: #475569;
        margin-bottom: 0.5rem;
        font-size: 0.9rem;
    }
    .selectpicker {
        border-radius: 0.75rem !important;
    }
    .input-group-text {
        border-radius: 0.75rem 0 0 0.75rem;
        background: #f8fafc;
        border: 1.5px solid #e2e8f0;
        border-right: none;
    }
    .btn-submit-premium {
        background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
        color: white !important;
        border: none;
        padding: 1rem 3rem;
        font-weight: 800;
        border-radius: 1rem;
        box-shadow: 0 10px 15px -3px rgba(59, 130, 246, 0.3);
        transition: all 0.3s ease;
        text-transform: uppercase;
        letter-spacing: 0.05em;
    }
    .btn-submit-premium:hover {
        transform: translateY(-2px);
        box-shadow: 0 15px 20px -5px rgba(59, 130, 246, 0.4);
    }
    .dropzone {
        border: 2px dashed #3b82f6 !important;
        border-radius: 1.25rem !important;
        background: #f8fafc !important;
    }
    .dropzone .dz-message {
        font-weight: 700;
        color: #64748b;
    }
    .validation-msg {
        color: #ef4444;
        font-size: 0.8rem;
        font-weight: 600;
        margin-top: 0.25rem;
        display: block;
    }
</style>

<section class="forms p-4 bg-light min-vh-100">
    <div class="container-fluid">
        <div class="form-container-premium">
            <div class="form-header-premium">
                <h4><i class="dripicons-plus"></i> Add Product</h4>
                <p>Register a new product in your inventory with full tracking and variants.</p>
            </div>

            <p class="italic text-muted mb-4"><i class="dripicons-information"></i> <small>The field labels marked with * are required input fields.</small></p>
            
            <form id="product-form">
                                <div class="row">
                                    <div class="col-md-12">
                                        <h5 class="form-section-title"><i class="dripicons-information"></i> General Information</h5>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label>Product Type *</label>
                                            <div class="input-group">
                                                <select name="type" required class="form-control selectpicker" id="type">
                                                    <option value="standard">Standard</option>
                                                    <option value="combo">Combo</option>
                                                    <option value="digital">Digital</option>
                                                    <option value="service">Service</option>
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label>Product Name *</label>
                                            <input type="text" name="name" class="form-control" id="name" required>
                                            <span class="validation-msg" id="name-error"></span>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label>Product Code *</label>
                                            <div class="input-group">
                                                <input type="text" name="code" class="form-control" id="code" required>
                                                <div class="input-group-append">
                                                    <button id="genbutton" type="button" class="btn btn-default" style="border-radius: 0 0.75rem 0.75rem 0; border: 1.5px solid #e2e8f0; border-left: none; background: #f8fafc;" title="Generate"><i class="fa fa-refresh"></i></button>
                                                </div>
                                            </div>
                                            <span class="validation-msg" id="code-error"></span>
                                        </div>
                                    </div>

                                    <div id="digital" class="col-md-6">
                                        <div class="form-group">
                                            <label>Attach File *</label>
                                            <input type="file" name="file" class="form-control">
                                            <span class="validation-msg"></span>
                                        </div>
                                    </div>
                                    
                                    <div id="combo" class="col-md-12 mb-4">
                                        <div class="p-4" style="background: #f8fafc; border-radius: 1rem; border: 1px solid #e2e8f0;">
                                            <label class="mb-2">Select Products for Combo</label>
                                            <div class="search-box input-group mb-3">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text"><i class="fa fa-barcode"></i></span>
                                                </div>
                                                <input type="text" name="product_code_name" id="lims_productcodeSearch" placeholder="Scan barcode or type name..." class="form-control" />
                                            </div>
                                            <div class="table-responsive">
                                                <table id="myTable" class="table order-list">
                                                    <thead>
                                                        <tr>
                                                            <th>Product</th>
                                                            <th>Quantity</th>
                                                            <th>Unit Price</th>
                                                            <th class="text-right"><i class="dripicons-trash"></i></th>
                                                        </tr>
                                                    </thead>
                                                    <tbody></tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-12 mt-3">
                                        <h5 class="form-section-title"><i class="dripicons-tags"></i> Classification</h5>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label>Brand</label>
                                            <select name="brand_id" id="brand_id" class="selectpicker form-control" data-live-search="true" title="Select Brand...">
                                                @foreach($lims_brand_list as $brand)
                                                    <option value="{{$brand->id}}">{{$brand->title}}</option>
                                                @endforeach
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label>Category *</label>
                                            <select name="category_id" id="category_id" required class="selectpicker form-control" data-live-search="true" title="Select Category...">
                                                @foreach($lims_category_list as $category)
                                                    <option value="{{$category->id}}">{{$category->name}}</option>
                                                @endforeach
                                            </select>
                                            <span class="validation-msg"></span>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label>HSN Code *</label>
                                            <input type="text" class="form-control" maxlength="10" placeholder="Enter HSN Code" id="hsn_code" name="hsn_code" required>
                                            <span class="validation-msg" id="hsn_code-error"></span>
                                        </div>
                                    </div>

                                    <div class="col-md-12 mt-3">
                                        <h5 class="form-section-title"><i class="dripicons-wallet"></i> Financial Details</h5>
                                    </div>
                                    <div id="cost" class="col-md-6">
                                        <div class="form-group">
                                            <label>Product Cost *</label>
                                            <div class="input-group">
                                                <div class="input-group-prepend"><span class="input-group-text">{{config('currency')}}</span></div>
                                                <input type="number" name="cost" required class="form-control" step="any" placeholder="0.00">
                                            </div>
                                            <span class="validation-msg"></span>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label>Product Price *</label>
                                            <div class="input-group">
                                                <div class="input-group-prepend"><span class="input-group-text">{{config('currency')}}</span></div>
                                                <input type="number" name="price" required class="form-control" step="any" placeholder="0.00">
                                            </div>
                                            <span class="validation-msg"></span>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label>Product Tax</label>
                                            <select name="tax_id" class="form-control selectpicker">
                                                <option value="">No Tax</option>
                                                @foreach($lims_tax_list as $tax)
                                                    <option value="{{$tax->id}}">{{$tax->name}}</option>
                                                @endforeach
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label>Tax Method</label>
                                            <select name="tax_method" class="form-control selectpicker">
                                                <option value="1">Exclusive</option>
                                                <option value="2" selected>Inclusive</option>
                                            </select>
                                        </div>
                                    </div>

                                    <div class="col-md-12 mt-3">
                                        <h5 class="form-section-title"><i class="dripicons-box"></i> Inventory & Features</h5>
                                    </div>
                                    <div id="unit" class="col-md-12 p-0">
                                        <div class="row m-0">
                                            <div class="col-md-6 form-group">
                                                <label>Product Unit *</label>
                                                <select required class="form-control selectpicker" name="unit_id">
                                                    <option value="" disabled selected>Select Base Unit...</option>
                                                    @foreach($lims_unit_list as $unit)
                                                        @if($unit->base_unit == null)
                                                            <option value="{{$unit->id}}">{{$unit->unit_name}}</option>
                                                        @endif
                                                    @endforeach
                                                </select>
                                                <span class="validation-msg"></span>
                                            </div>
                                            <div class="col-md-6 form-group">
                                                <label>Sale Unit</label>
                                                <select class="form-control selectpicker" name="sale_unit_id"></select>
                                            </div>
                                            <div class="col-md-6 form-group">
                                                <label>Purchase Unit</label>
                                                <select class="form-control selectpicker" name="purchase_unit_id"></select>
                                            </div>
                                        </div>
                                    </div>
                                    <div id="alert-qty" class="col-md-6">
                                        <div class="form-group">
                                            <label>Alert Quantity</label>
                                            <input type="number" name="alert_quantity" class="form-control" step="any" placeholder="Threshold for low stock">
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label>Batch No * (MMYY)</label>
                                            <input type="text" class="form-control" maxlength="4" placeholder="e.g. 1224" id="batchno" name="batchno" required>
                                            <span class="validation-msg" id="batchno-error"></span>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label>Product Height (INCH)</label>
                                            <input type="number" name="product_height" class="form-control" step="any" placeholder="Enter height">
                                        </div>
                                    </div>

                                    <div class="col-md-12 mt-4">
                                        <div class="p-4" style="background: #f8fafc; border-radius: 1rem; border: 1px solid #f1f5f9;">
                                            <div class="row">
                                                <div class="col-md-6 mb-3">
                                                    <div class="form-group custom-control custom-checkbox">
                                                        <input type="checkbox" name="featured" value="1" class="custom-control-input" id="featured-check">
                                                        <label class="custom-control-label" for="featured-check" style="color: #1e293b; font-weight: 600;">Featured Product</label>
                                                    </div>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <div class="form-group custom-control custom-checkbox">
                                                        <input name="is_diffPrice" type="checkbox" id="is-diffPrice" value="1" class="custom-control-input">
                                                        <label class="custom-control-label" for="is-diffPrice" style="color: #1e293b; font-weight: 600;">Warehouse Prices</label>
                                                    </div>
                                                </div>
                                                <div class="col-md-6 mb-0">
                                                    <div class="form-group custom-control custom-checkbox">
                                                        <input name="is_batch" type="checkbox" id="is-batch" value="1" class="custom-control-input">
                                                        <label class="custom-control-label" for="is-batch" style="color: #1e293b; font-weight: 600;">Batch/Expiry</label>
                                                    </div>
                                                </div>
                                                <div class="col-md-6 mb-0">
                                                    <div class="form-group custom-control custom-checkbox">
                                                        <input name="is_variant" type="checkbox" id="is-variant" value="1" class="custom-control-input">
                                                        <label class="custom-control-label" for="is-variant" style="color: #1e293b; font-weight: 600;">Has Variants</label>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-12" id="diffPrice-section">
                                        <div class="mt-4 p-3" style="background: white; border-radius: 1rem; border: 1px solid #f1f5f9;">
                                            <h6 class="mb-3 font-weight-bold">Warehouse-Specific Pricing</h6>
                                            <div class="table-responsive">
                                                <table id="diffPrice-table" class="table">
                                                    <thead class="bg-light">
                                                        <tr><th>Warehouse</th><th>Price</th></tr>
                                                    </thead>
                                                    <tbody>
                                                        @foreach($lims_warehouse_list as $warehouse)
                                                            <tr>
                                                                <td><input type="hidden" name="warehouse_id[]" value="{{$warehouse->id}}">{{$warehouse->name}}</td>
                                                                <td><input type="number" name="diff_price[]" class="form-control" placeholder="Override Price"></td>
                                                            </tr>
                                                        @endforeach
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-12" id="variant-section">
                                        <div class="mt-4 p-3" style="background: white; border-radius: 1rem; border: 1px solid #f1f5f9;">
                                            <h6 class="mb-3 font-weight-bold">Manage Variants</h6>
                                            <div class="form-group mb-3">
                                                <input type="text" name="variant" class="form-control" placeholder="Type variant and press comma (e.g. Red, Blue, Large)">
                                            </div>
                                            <div class="table-responsive">
                                                <table id="variant-table" class="table variant-list">
                                                    <thead class="bg-light">
                                                        <tr><th><i class="dripicons-view-apps"></i></th><th>Name</th><th>Item Code</th><th>Additional Price</th><th><i class="dripicons-trash"></i></th></tr>
                                                    </thead>
                                                    <tbody></tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-12 mt-3">
                                        <h5 class="form-section-title"><i class="dripicons-photo"></i> Media & Details</h5>
                                    </div>
                                    <div class="col-md-12">
                                        <div class="form-group">
                                            <label>Product Gallery</label>
                                            <div id="imageUpload" class="dropzone"></div>
                                            <span class="validation-msg" id="image-error"></span>
                                        </div>
                                    </div>
                                    <div class="col-md-12">
                                        <div class="form-group">
                                            <label>Product Description</label>
                                            <textarea name="product_details" class="form-control" rows="4" placeholder="Detailed product specifications..."></textarea>
                                        </div>
                                    </div>

                                    <div class="col-md-12 mt-4">
                                        <div class="p-3 mb-4" style="background: #fefce8; border-radius: 1rem; border: 1px solid #fef08a;">
                                            <div class="custom-control custom-checkbox">
                                                <input name="promotion" type="checkbox" id="promotion" value="1" class="custom-control-input">
                                                <label class="custom-control-label" for="promotion" style="color: #854d0e; font-weight: 800;">Enable Promotional Pricing</label>
                                            </div>
                                            <div class="row mt-3" id="promotion-fields">
                                                <div class="col-md-6" id="promotion_price">
                                                    <label>Promo Price</label>
                                                    <input type="number" name="promotion_price" class="form-control" step="any" />
                                                </div>
                                                <div class="col-md-6" id="start_date">
                                                    <label>Starts On</label>
                                                    <input type="text" name="starting_date" id="starting_date" class="form-control" />
                                                </div>
                                                <div class="col-md-6" id="last_date">
                                                    <label>Ends On</label>
                                                    <input type="text" name="last_date" id="ending_date" class="form-control" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-group mt-5 text-center">
                                    <button type="button" id="submit-btn" class="btn btn-submit-premium">
                                        <i class="dripicons-checkmark mr-2"></i> Save Product
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
</section>


@endsection
@push('scripts')
    <script type="text/javascript">

        $("ul#product").siblings('a').attr('aria-expanded', 'true');
        $("ul#product").addClass("show");
        $("ul#product #product-create-menu").addClass("active");

        $("#digital").hide();
        $("#combo").hide();
        $("#variant-section").hide();
        $("#diffPrice-section").hide();
        $("#promotion_price").hide();
        $("#start_date").hide();
        $("#last_date").hide();

        $('[data-toggle="tooltip"]').tooltip();

        $.ajaxSetup({
            headers: {
                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
            }
        });

        $('#genbutton').on("click", function () {

            $.get('gencode', function (data) {
                $("input[name='code']").val(data);
            });
        });



        tinymce.init({
            selector: 'textarea',
            height: 130,
            plugins: [
                'advlist autolink lists link image charmap print preview anchor textcolor',
                'searchreplace visualblocks code fullscreen',
                'insertdatetime media table contextmenu paste code wordcount'
            ],
            toolbar: 'insert | undo redo |  formatselect | bold italic backcolor  | alignleft aligncenter alignright alignjustify | bullist numlist outdent indent | removeformat',
            branding: false
        });

        $('select[name="type"]').on('change', function () {
            if ($(this).val() == 'combo') {
                $("input[name='cost']").prop('required', false);
                $("select[name='unit_id']").prop('required', false);
                hide();
                $("#combo").show(300);
                $("input[name='price']").prop('disabled', true);
                $("#is-variant").prop("checked", false);
                $("#is-diffPrice").prop("checked", false);
                $("#variant-section, #variant-option, #diffPrice-option, #diffPrice-section").hide(300);
            }
            else if ($(this).val() == 'digital') {
                $("input[name='cost']").prop('required', false);
                $("select[name='unit_id']").prop('required', false);
                $("input[name='file']").prop('required', true);
                hide();
                $("#digital").show(300);
                $("#combo").hide(300);
                $("input[name='price']").prop('disabled', false);
                $("#is-variant").prop("checked", false);
                $("#is-diffPrice").prop("checked", false);
                $("#variant-section, #variant-option, #diffPrice-option, #diffPrice-section").hide(300);
            }
            else if ($(this).val() == 'service') {
                $("input[name='cost']").prop('required', false);
                $("select[name='unit_id']").prop('required', false);
                $("input[name='file']").prop('required', true);
                hide();
                $("#combo").hide(300);
                $("#digital").hide(300);
                $("input[name='price']").prop('disabled', false);
                $("#is-variant").prop("checked", false);
                $("#variant-section, #variant-option").hide(300);
            }
            else if ($(this).val() == 'standard') {
                $("input[name='cost']").prop('required', true);
                $("select[name='unit_id']").prop('required', true);
                $("input[name='file']").prop('required', false);
                $("#cost").show(300);
                $("#unit").show(300);
                $("#alert-qty").show(300);
                $("#variant-option").show(300);
                $("#diffPrice-option").show(300);
                $("#digital").hide(300);
                $("#combo").hide(300);
                $("input[name='price']").prop('disabled', false);
            }
        });

        $('select[name="unit_id"]').on('change', function () {

            unitID = $(this).val();
            if (unitID) {
                populate_category(unitID);
            } else {
                $('select[name="sale_unit_id"]').empty();
                $('select[name="purchase_unit_id"]').empty();
            }
        });
        <?php $productArray = []; ?>
        var lims_product_code = [
            @foreach($lims_product_list_without_variant as $product)
                                <?php
                $productArray[] = htmlspecialchars($product->code . ' (' . $product->name . ')');
                                ?>
            @endforeach
            @foreach($lims_product_list_with_variant as $product)
                                    <?php
                $productArray[] = htmlspecialchars($product->item_code . ' (' . $product->name . ')');
                                    ?>
            @endforeach
            <?php
    echo '"' . implode('","', $productArray) . '"';
                    ?> ];

        var lims_productcodeSearch = $('#lims_productcodeSearch');

        lims_productcodeSearch.autocomplete({
            source: function (request, response) {
                var matcher = new RegExp(".?" + $.ui.autocomplete.escapeRegex(request.term), "i");
                response($.grep(lims_product_code, function (item) {
                    return matcher.test(item);
                }));
            },
            select: function (event, ui) {
                var data = ui.item.value;
                $.ajax({
                    type: 'GET',
                    url: 'lims_product_search',
                    data: {
                        data: data
                    },
                    success: function (data) {
                        //console.log(data);
                        var flag = 1;
                        $(".product-id").each(function () {
                            if ($(this).val() == data[8]) {
                                alert('Duplicate input is not allowed!')
                                flag = 0;
                            }
                        });
                        $("input[name='product_code_name']").val('');
                        if (flag) {
                            var newRow = $("<tr>");
                            var cols = '';
                            cols += '<td>' + data[0] + ' [' + data[1] + ']</td>';
                            cols += '<td><input type="number" class="form-control qty" name="product_qty[]" value="1" step="any"/></td>';
                            cols += '<td><input type="number" class="form-control unit_price" name="unit_price[]" value="' + data[2] + '" step="any"/></td>';
                            cols += '<td><button type="button" class="ibtnDel btn btn-sm btn-danger">X</button></td>';
                            cols += '<input type="hidden" class="product-id" name="product_id[]" value="' + data[8] + '"/>';
                            cols += '<input type="hidden" class="" name="variant_id[]" value="' + data[9] + '"/>';

                            newRow.append(cols);
                            $("table.order-list tbody").append(newRow);
                            calculate_price();
                        }
                    }
                });
            }
        });

        //Change quantity or unit price
        $("#myTable").on('input', '.qty , .unit_price', function () {
            calculate_price();
        });

        //Delete product
        $("table.order-list tbody").on("click", ".ibtnDel", function (event) {
            $(this).closest("tr").remove();
            calculate_price();
        });

        function hide() {
            $("#cost").hide(300);
            $("#unit").hide(300);
            $("#alert-qty").hide(300);
        }

        function calculate_price() {
            var price = 0;
            $(".qty").each(function () {
                rowindex = $(this).closest('tr').index();
                quantity = $(this).val();
                unit_price = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ') .unit_price').val();
                price += quantity * unit_price;
            });
            $('input[name="price"]').val(price);
        }

        function populate_category(unitID) {
            $.ajax({
                url: 'saleunit/' + unitID,
                type: "GET",
                dataType: "json",
                success: function (data) {
                    $('select[name="sale_unit_id"]').empty();
                    $('select[name="purchase_unit_id"]').empty();
                    $.each(data, function (key, value) {
                        $('select[name="sale_unit_id"]').append('<option value="' + key + '">' + value + '</option>');
                        $('select[name="purchase_unit_id"]').append('<option value="' + key + '">' + value + '</option>');
                    });
                    $('.selectpicker').selectpicker('refresh');
                },
            });
        }

        $("input[name='is_batch']").on("change", function () {
            if ($(this).is(':checked')) {
                $("#variant-option").hide(300);
            }
            else
                $("#variant-option").show(300);
        });

        $("input[name='is_variant']").on("change", function () {
            if ($(this).is(':checked')) {
                $("#variant-section").show(300);
                $("#batch-option").hide(300);
            }
            else {
                $("#variant-section").hide(300);
                $("#batch-option").show(300);
            }
        });

        $("input[name='is_diffPrice']").on("change", function () {
            if ($(this).is(':checked')) {
                $("#diffPrice-section").show(300);
            }
            else
                $("#diffPrice-section").hide(300);
        });

        $("input[name='variant']").on("input", function () {
            if ($("#code").val() == '') {
                $("input[name='variant']").val('');
                alert('Please fillup above information first.');
            }
            else if ($(this).val().indexOf(',') > -1) {
                var variant_name = $(this).val().slice(0, -1);
                var item_code = variant_name + '-' + $("#code").val();
                var newRow = $("<tr>");
                var cols = '';
                cols += '<td style="cursor:grab"><i class="dripicons-view-apps"></i></td>';
                cols += '<td><input type="text" class="form-control" name="variant_name[]" value="' + variant_name + '" /></td>';
                cols += '<td><input type="text" class="form-control" name="item_code[]" value="' + item_code + '" /></td>';
                cols += '<td><input type="number" class="form-control" name="additional_price[]" value="" step="any" /></td>';
                cols += '<td><button type="button" class="vbtnDel btn btn-sm btn-danger">X</button></td>';

                $("input[name='variant']").val('');
                newRow.append(cols);
                $("table.variant-list tbody").append(newRow);
            }
        });

        //Delete variant
        $("table#variant-table tbody").on("click", ".vbtnDel", function (event) {
            $(this).closest("tr").remove();
        });

        $("#promotion").on("change", function () {
            if ($(this).is(':checked')) {
                $("#starting_date").val($.datepicker.formatDate('dd-mm-yy', new Date()));
                $("#promotion_price").show(300);
                $("#start_date").show(300);
                $("#last_date").show(300);
            }
            else {
                $("#promotion_price").hide(300);
                $("#start_date").hide(300);
                $("#last_date").hide(300);
            }
        });

        var starting_date = $('#starting_date');
        starting_date.datepicker({
            format: "dd-mm-yyyy",
            startDate: "<?php echo date('d-m-Y'); ?>",
            autoclose: true,
            todayHighlight: true
        });

        var ending_date = $('#ending_date');
        ending_date.datepicker({
            format: "dd-mm-yyyy",
            startDate: "<?php echo date('d-m-Y'); ?>",
            autoclose: true,
            todayHighlight: true
        });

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
        //dropzone portion
        Dropzone.autoDiscover = false;

        jQuery.validator.setDefaults({
            errorPlacement: function (error, element) {
                if (error.html() == 'Select Category...')
                    error.html('This field is required.');
                $(element).closest('div.form-group').find('.validation-msg').html(error.html());
            },
            highlight: function (element) {
                $(element).closest('div.form-group').removeClass('has-success').addClass('has-error');
            },
            unhighlight: function (element, errorClass, validClass) {
                $(element).closest('div.form-group').removeClass('has-error').addClass('has-success');
                $(element).closest('div.form-group').find('.validation-msg').html('');
            }
        });

        function validate() {
            var product_code = $("input[name='code']").val();
            var exp = /^\d+$/;

            if (!(product_code.match(exp))) {
                alert('Product code must be numeric.');
                return false;
            }

            if ($("#type").val() == 'combo') {
                var rownumber = $('table.order-list tbody tr:last').index();
                if (rownumber < 0) {
                    alert("Please insert product to table!")
                    return false;
                }
            }
            if ($("#is-variant").is(":checked")) {
                rowindex = $("table#variant-table tbody tr:last").index();
                if (rowindex < 0) {
                    alert('This product has variant. Please insert variant to table');
                    return false;
                }
            }
            $("input[name='price']").prop('disabled', false);
            return true;
        }

        $("table#variant-table tbody").sortable({
            items: 'tr',
            cursor: 'grab',
            opacity: 0.5,
        });

        $(".dropzone").sortable({
            items: '.dz-preview',
            cursor: 'grab',
            opacity: 0.5,
            containment: '.dropzone',
            distance: 20,
            tolerance: 'pointer',
            stop: function () {
                var queue = myDropzone.getAcceptedFiles();
                newQueue = [];
                $('#imageUpload .dz-preview .dz-filename [data-dz-name]').each(function (count, el) {
                    var name = el.innerHTML;
                    queue.forEach(function (file) {
                        if (file.name === name) {
                            newQueue.push(file);
                        }
                    });
                });
                myDropzone.files = newQueue;
            }
        });

        myDropzone = new Dropzone('div#imageUpload', {
            addRemoveLinks: true,
            autoProcessQueue: false,
            uploadMultiple: true,
            parallelUploads: 100,
            maxFilesize: 12,
            paramName: 'image',
            clickable: true,
            method: 'POST',
            url: '{{route('products.store')}}',
            headers: {
                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
            },
            renameFile: function (file) {
                var dt = new Date();
                var time = dt.getTime();
                return time + file.name;
            },
            acceptedFiles: ".jpeg,.jpg,.png,.gif",
            init: function () {
                var myDropzone = this;
                $('#submit-btn').on("click", function (e) {
                    e.preventDefault();
                    if ($("#product-form").valid() && validate()) {
                        tinyMCE.triggerSave();
                        if (myDropzone.getAcceptedFiles().length) {
                            myDropzone.processQueue();
                        }
                        else {
                            $.ajax({
                                type: 'POST',
                                url: '{{route('products.store')}}',
                                data: $("#product-form").serialize(),
                                success: function (response) {
                                    //console.log(response);
                                    location.href = '../products';
                                },
                                error: function (response) {
                                    if (response.responseJSON.errors.name) {
                                        $("#name-error").text(response.responseJSON.errors.name);
                                    }
                                    else if (response.responseJSON.errors.code) {
                                        $("#code-error").text(response.responseJSON.errors.code);
                                    }
                                },
                            });
                        }
                    }
                });

                this.on('sending', function (file, xhr, formData) {
                    // Append all form inputs to the formData Dropzone will POST
                    var data = $("#product-form").serializeArray();
                    $.each(data, function (key, el) {
                        formData.append(el.name, el.value);
                    });
                });
            },
            error: function (file, response) {
                console.log(response);
                if (response.errors.name) {
                    $("#name-error").text(response.errors.name);
                    this.removeAllFiles(true);
                }
                else if (response.errors.code) {
                    $("#code-error").text(response.errors.code);
                    this.removeAllFiles(true);
                }
                else {
                    try {
                        var res = JSON.parse(response);
                        if (typeof res.message !== 'undefined' && !$modal.hasClass('in')) {
                            $("#success-icon").attr("class", "fas fa-thumbs-down");
                            $("#success-text").html(res.message);
                            $modal.modal("show");
                        } else {
                            if ($.type(response) === "string")
                                var message = response; //dropzone sends it's own error messages in string
                            else
                                var message = response.message;
                            file.previewElement.classList.add("dz-error");
                            _ref = file.previewElement.querySelectorAll("[data-dz-errormessage]");
                            _results = [];
                            for (_i = 0, _len = _ref.length; _i < _len; _i++) {
                                node = _ref[_i];
                                _results.push(node.textContent = message);
                            }
                            return _results;
                        }
                    } catch (error) {
                        console.log(error);
                    }
                }
            },
            successmultiple: function (file, response) {
                location.href = '../products';
                //console.log(file, response);
            },
            completemultiple: function (file, response) {
                console.log(file, response, "completemultiple");
            },
            reset: function () {
                console.log("resetFiles");
                this.removeAllFiles(true);
            }
        });

    </script>
@endpush