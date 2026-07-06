@extends('layout.main') @section('content')
@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif
<style>
    .search-box.input-group {
        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
        border-radius: 12px;
        overflow: hidden;
        transition: all 0.3s ease;
    }
    .search-box.input-group:focus-within {
        box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        transform: translateY(-2px);
    }
    .search-box .btn {
        border: none;
        background: #f8fafc;
        color: #64748b;
    }
    .search-box input {
        border: none;
        padding: 1.2rem;
        font-size: 1rem;
    }
    .search-box input:focus {
        box-shadow: none;
    }
    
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
        letter-spacing: -0.025em;
    }

    .table thead th {
        background: #f8fafc;
        color: #64748b;
        font-weight: 600;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.05em;
        border: none;
        padding: 1rem;
    }
    .table tbody td {
        padding: 1.25rem 1rem;
        vertical-align: middle;
        border-bottom: 1px solid #f1f5f9;
    }
    
    .print-options {
        background: #f8fafc;
        border-radius: 12px;
        padding: 1.5rem;
        margin-top: 2rem;
    }
    .option-item {
        display: inline-flex;
        align-items: center;
        margin-right: 2rem;
        cursor: pointer;
        user-select: none;
    }
    .option-item input {
        width: 18px;
        height: 18px;
        margin-right: 8px;
        cursor: pointer;
    }
    .option-item span {
        font-weight: 600;
        color: #475569;
    }

    .btn-primary {
        background: #4f46e5;
        border: none;
        padding: 0.75rem 2rem;
        font-weight: 600;
        border-radius: 10px;
        box-shadow: 0 4px 6px -1px rgba(79, 70, 229, 0.4);
        transition: all 0.2s;
    }
    .btn-primary:hover {
        background: #4338ca;
        transform: translateY(-1px);
        box-shadow: 0 10px 15px -3px rgba(79, 70, 229, 0.4);
    }

    .modal-content {
        border-radius: 20px;
        border: none;
    }
    .modal-header {
        border-bottom: 1px solid #f1f5f9;
        padding: 1.5rem;
    }
    #print-btn {
        background: #10b981;
        color: white;
        border: none;
        padding: 0.5rem 1.25rem;
        border-radius: 8px;
        font-weight: 600;
    }

    @media print {
        .hidden-print {
            display: none !important;
        }
        @page { size: auto; margin: 5mm !important; }
        body { margin: 0; padding: 0; }
        .modal-body { padding: 0 !important; }
        .modal-header, .modal-footer { display: none !important; }
    }
</style>

<div class="side-navbar-wrapper">
    <section class="forms">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-12">
                    <div class="card mt-4">
                        <div class="card-header">
                            <h4><i class="dripicons-print mr-2"></i> Print Barcode</h4>
                        </div>
                        <div class="card-body">
                            <p class="text-muted mb-4">Search and select products to generate and print barcodes.</p>
                            
                            <div class="row">
                                <div class="col-md-8 mx-auto">
                                    <div class="search-box input-group">
                                        <button type="button" class="btn btn-lg"><i class="fa fa-barcode"></i></button>
                                        <input type="text" name="product_code_name" id="lims_productcodeSearch" placeholder="Scan barcode or type product name..." class="form-control" />
                                    </div>
                                </div>
                            </div>

                            <div class="row mt-5">
                                <div class="col-md-12">
                                    <div class="table-responsive">
                                        <table id="myTable" class="table order-list">
                                            <thead>
                                                <tr>
                                                    <th>Product Name</th>
                                                    <th>Code</th>
                                                    <th width="150">Quantity</th>
                                                    <th width="100" class="text-right">Action</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>

                            <div class="print-options mt-4">
                                <h6 class="mb-3 text-uppercase font-weight-bold text-secondary small">Printing Options</h6>
                                <div class="d-flex flex-wrap">
                                    <label class="option-item">
                                        <input type="checkbox" name="name" checked/> <span>Product Name</span>
                                    </label>
                                    <label class="option-item">
                                        <input type="checkbox" name="height" checked/> <span>Product Height</span>
                                    </label>
                                    <label class="option-item">
                                        <input type="checkbox" name="price" checked/> <span>Price (MRP)</span>
                                    </label>
                                    <label class="option-item">
                                        <input type="checkbox" name="promo_price"/> <span>Promotional Price</span>
                                    </label>
                                </div>

                                <div class="row mt-4">
                                    <div class="col-md-4">
                                        <label class="font-weight-bold text-dark small">Paper Size *</label>
                                        <select class="form-control selectpicker" name="paper_size" required id="paper-size">
                                            <option value="0">Select size...</option>
                                            <option value="36">36 mm (1.4 inch)</option>
                                            <option value="24">24 mm (0.94 inch)</option>
                                            <option value="18">18 mm (0.7 inch)</option>
                                        </select>
                                    </div>
                                </div>
                            </div>

                            <div class="form-group mt-5 text-center">
                                <button type="button" class="btn btn-primary btn-lg px-5" id="submit-button">
                                    <i class="fa fa-check-circle mr-2"></i> Generate Barcodes
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div id="print-barcode" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
            <div role="document" class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header d-flex justify-content-between align-items-center">
                        <h5 id="modal_header" class="modal-title font-weight-bold">Barcode Preview</h5>
                        <div class="d-flex align-items-center">
                            <button id="print-btn" type="button" class="btn mr-3"><i class="dripicons-print mr-1"></i> Print</button>
                            <button type="button" id="close-btn" data-dismiss="modal" class="close p-0 m-0"><i class="dripicons-cross"></i></button>
                        </div>
                    </div>
                    <div class="modal-body p-4 bg-light">
                        <div id="label-content" class="bg-white p-3 shadow-sm rounded">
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
    $("ul#product #printBarcode-menu").addClass("active");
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
        echo  '"'.implode('","', $productArray).'"';
    ?>
    ];

    var lims_productcodeSearch = $('#lims_productcodeSearch');

    lims_productcodeSearch.autocomplete({
    source: function(request, response) {
        var matcher = new RegExp(".?" + $.ui.autocomplete.escapeRegex(request.term), "i");
        response($.grep(lims_product_code, function(item) {
            return matcher.test(item);
        }));
    },
    select: function(event, ui) {
        var data = ui.item.value;
        $.ajax({
            type: 'GET',
            url: 'lims_product_search',
            data: {
                data: data
            },
            success: function(data) {
                var flag = 1;
                $(".product-code").each(function() {
                    if ($(this).text() == data[1]) {
                        alert('duplicate input is not allowed!')
                        flag = 0;
                    }
                });
                $("input[name='product_code_name']").val('');
                if(flag){
                    var newRow = $('<tr data-imagedata="'+data[3]+'" data-price="'+data[2]+'" data-promo-price="'+data[4]+'" data-currency="'+data[5]+'" data-currency-position="'+data[6]+'" data-height="'+data[10]+'">');
                    var cols = '';
                    cols += '<td>' + data[0] + '</td>';
                    cols += '<td class="product-code">' + data[1] + '</td>';
                    cols += '<td><input type="number" class="form-control qty" name="qty[]" value="1" /></td>';
                    cols += '<td class="text-right"><button type="button" class="ibtnDel btn btn-link text-danger p-0" style="font-size:1.25rem;"><i class="dripicons-trash"></i></button></td>';

                    newRow.append(cols);
                    $("table.order-list tbody").append(newRow);
                }
            }
        });
    }
});

    //Delete product
    $("table.order-list tbody").on("click", ".ibtnDel", function(event) {
        rowindex = $(this).closest('tr').index();
        $(this).closest("tr").remove();
    });

    $("#submit-button").on("click", function(event) {
        paper_size = ($("#paper-size").val());
        if(paper_size != "0") {
            var product_name = [];
            var code = [];
            var price = [];
            var promo_price = [];
            var qty = [];
            var barcode_image = [];
            var currency = [];
            var currency_position = [];
            var product_height = [];
            var rownumber = $('table.order-list tbody tr:last').index();
            for(i = 0; i <= rownumber; i++){
                product_name.push($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('td:nth-child(1)').text());
                code.push($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('td:nth-child(2)').text());
                price.push($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').data('price'));
                promo_price.push($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').data('promo-price'));
                currency.push($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').data('currency'));
                currency_position.push($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').data('currency-position'));
                product_height.push($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').data('height'));
                qty.push($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.qty').val());
                barcode_image.push($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').data('imagedata'));
            }
            var htmltext = '<table class="barcodelist" id = "barcodelist" style="width:100%" >';
            /*$.each(qty, function(index){
                i = 0;
                while(i < qty[index]){
                    if(i % 2 == 0)
                        htmltext +='<tr>';
                    htmltext +='<td style="width:164px;height:88%;padding-top:7px;vertical-align:middle;text-align:center">';
                    htmltext += product_name[index] + '<br>';
                    htmltext += '<img style="max-width:150px;" src="data:image/png;base64,'+barcode_image[index]+'" alt="barcode" /><br>';
                    htmltext += '<strong>'+code[index]+'</strong><br>';
                    htmltext += 'price: '+price[index];
                    htmltext +='</td>';
                    if(i % 2 != 0)
                        htmltext +='</tr>';
                    i++;
                }
            });*/
            let j = 1;
            $.each(qty, function(index){
                i = 1;
                while(i <= qty[index]) {
                    if(j % 5 == 1)
                        htmltext +='<tr>';
                    
                    let cellStyle = 'text-align:center;vertical-align:middle;padding:10px 5px;box-sizing:border-box;';
                    if(paper_size == 36)
                        htmltext +='<td style="width:164px;height:88%;' + cellStyle + '">';
                    else if(paper_size == 24)
                        htmltext +='<td style="width:164px;height:100%;font-size:12px;' + cellStyle + '">';
                    else if(paper_size == 18)
                        htmltext +='<td style="width:3.9cm;height:2.1cm;font-size:10px;' + cellStyle + '">';

                    if($('input[name="name"]').is(":checked")) {
                        let nameToDisplay = product_name[index];
                        if($('input[name="height"]').is(":checked") && product_height[index] && product_height[index] != 'null') {
                            nameToDisplay += ' H-' + product_height[index];
                        }
                        htmltext += '<div style="margin-bottom:2px;">' + nameToDisplay + '</div>';
                    } else if($('input[name="height"]').is(":checked") && product_height[index] && product_height[index] != 'null') {
                        htmltext += '<div style="margin-bottom:2px;">H-' + product_height[index] + '</div>';
                    }

                    let imgWidth = (paper_size == 18) ? '100%' : '150px';
                    htmltext += '<img style="max-width:' + imgWidth + ';display:block;margin:0 auto;" src="data:image/png;base64,'+barcode_image[index]+'" alt="barcode" />';

                    // Price (MRP)
                    let formattedPrice = '';
                    if(currency_position[index] == 'prefix')
                        formattedPrice = currency[index] + ' ' + price[index];
                    else
                        formattedPrice = price[index] + ' ' + currency[index];
                    
                    htmltext += '<div style="font-weight:bold;font-size:1.2em;margin-top:1px;">MRP: ' + formattedPrice + '</div>';

                    htmltext +='</td>';
                    i++;
                    j++;
                    if(j % 5 == 1)
                        htmltext +='</tr>';
                }
            });
            htmltext += '</table">';
            $('#label-content').html(htmltext);
            $('#print-barcode').modal('show');
        }
        else
            alert('Please select paper size');
    });

    /*$("#print-btn").on("click", function(){
          var divToPrint=document.getElementById('print-barcode');
          var newWin=window.open('','Print-Window');
          newWin.document.open();
          newWin.document.write('<style type="text/css">@media print { #modal_header { display: none } #print-btn { display: none } #close-btn { display: none } } table.barcodelist { page-break-inside:auto } table.barcodelist tr { page-break-inside:avoid; page-break-after:auto }</style><body onload="window.print()">'+divToPrint.innerHTML+'</body>');
          newWin.document.close();
          setTimeout(function(){newWin.close();},10);
    });*/

    $("#print-btn").on("click", function() {
          var divToPrint=document.getElementById('print-barcode');
          var newWin=window.open('','Print-Window');
          newWin.document.open();
          newWin.document.write('<style type="text/css">@media print { #modal_header { display: none } #print-btn { display: none } #close-btn { display: none } } table.barcodelist { page-break-inside:auto } table.barcodelist tr { page-break-inside:avoid; page-break-after:auto }</style><body onload="window.print()">'+divToPrint.innerHTML+'</body>');
          newWin.document.close();
          setTimeout(function(){newWin.close();},10);
    });

    @if(isset($prepopulated_products))
        $(document).ready(function() {
            var prepopulated = {!! json_encode($prepopulated_products) !!};
            $.each(prepopulated, function(index, data) {
                var newRow = $('<tr data-imagedata="'+data.imagedata+'" data-price="'+data.price+'" data-promo-price="'+data.promo_price+'" data-currency="'+data.currency+'" data-currency-position="'+data.currency_position+'" data-height="'+data.product_height+'">');
                var cols = '';
                cols += '<td>' + data.name + '</td>';
                cols += '<td class="product-code">' + data.code + '</td>';
                cols += '<td><input type="number" class="form-control qty" name="qty[]" value="'+data.qty+'" /></td>';
                cols += '<td class="text-right"><button type="button" class="ibtnDel btn btn-link text-danger p-0" style="font-size:1.25rem;"><i class="dripicons-trash"></i></button></td>';

                newRow.append(cols);
                $("table.order-list tbody").append(newRow);
            });
        });
    @endif

</script>
@endpush
