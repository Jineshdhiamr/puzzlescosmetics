<script type="text/javascript">
    function saleDetails(sale) {
        // sale[] index map (all plain values, no quotes):
        // [0]=date [1]=ref_no [2]=status [3]=biller_name [4]=biller_company [5]=biller_email
        // [6]=biller_phone [7]=biller_address [8]=biller_city [9]=cust_name [10]=cust_phone
        // [11]=cust_address [12]=cust_city [13]=id [14]=total_tax [15]=total_discount
        // [16]=total_price [17]=order_tax [18]=order_tax_rate [19]=order_discount
        // [20]=shipping [21]=grand_total [22]=paid_amount [23]=sale_note [24]=staff_note
        // [25]=delivery_date [26]=user_name [27]=user_email [28]=warehouse [29]=coupon_code [30]=coupon_discount

        var saleId = sale[13];

        // Set sale_id on the email form
        $("#sale-details input[name='sale_id']").val(saleId);

        // Open modal with loader
        $('#sale-details').modal('show');
        $('#sale-body').html('<div class="sale-modal-loading"><i class="dripicons-clockwise"></i><p class="mt-3">Loading sale details...</p></div>');

        var statusGreen = String(sale[2]).toLowerCase().includes('completed');
        var statusColor = statusGreen ? '#059669' : '#d97706';
        var statusBg    = statusGreen ? '#ecfdf5' : '#fffbeb';

        // --- Info Grid ---
        var headerHtml = `
        <div class="sale-info-grid">
            <div class="info-item">
                <span class="info-label">Date</span>
                <span class="info-value">${sale[0] || '-'}</span>
            </div>
            <div class="info-item">
                <span class="info-label">Reference</span>
                <span class="info-value text-primary font-weight-bold">${sale[1] || '-'}</span>
            </div>
            <div class="info-item">
                <span class="info-label">Warehouse</span>
                <span class="info-value">${sale[28] || '-'}</span>
            </div>
            <div class="info-item">
                <span class="info-label">Status</span>
                <span class="info-value">
                    <span style="background:${statusBg};color:${statusColor};padding:3px 12px;border-radius:50px;font-size:10px;font-weight:700;text-transform:uppercase;display:inline-block;">${sale[2] || '-'}</span>
                </span>
            </div>
            <div class="info-item">
                <span class="info-label">Delivery Date</span>
                <span class="info-value" style="color:#7c5cc4;">${sale[25] || 'N/A'}</span>
            </div>
        </div>

        <div class="row mb-4">
            <div class="col-md-6 mb-3 mb-md-0">
                <div class="address-card">
                    <h6><i class="dripicons-user"></i> From (Biller)</h6>
                    <p><strong>${sale[3] || ''}</strong></p>
                    <p>${sale[4] || ''}</p>
                    <p>${sale[5] || ''}</p>
                    <p>${sale[6] || ''}</p>
                    <p>${[sale[7], sale[8]].filter(Boolean).join(', ')}</p>
                </div>
            </div>
            <div class="col-md-6">
                <div class="address-card">
                    <h6><i class="dripicons-location"></i> To (Customer)</h6>
                    <p><strong>${sale[9] || ''}</strong></p>
                    <p>${sale[10] || ''}</p>
                    <p>${sale[11] || ''}</p>
                    <p>${sale[12] || ''}</p>
                </div>
            </div>
        </div>`;

        // Fetch product list
        $.get("{{ url('sales/product_sale') }}/" + saleId, function (data) {
            var name_code  = data[0] || {};
            var qty        = data[1] || {};
            var unit_code  = data[2] || {};
            var tax        = data[3] || {};
            var tax_rate   = data[4] || {};
            var discount   = data[5] || {};
            var subtotal   = data[6] || {};
            var batch_no   = data[7] || {};

            var keys = Object.keys(name_code);
            var productRows = '';

            if (keys.length === 0) {
                productRows = '<tr><td colspan="9" class="text-center text-muted py-4">No products found for this invoice.</td></tr>';
            } else {
                keys.forEach(function(idx, i) {
                    var q = parseFloat(qty[idx]) || 0;
                    var tot = parseFloat(subtotal[idx]) || 0;
                    var unitPrice = (q > 0) ? (tot / q).toFixed(2) : '0.00';
                    productRows += `<tr>
                        <td><strong>${i + 1}</strong></td>
                        <td>${name_code[idx] || ''}</td>
                        <td>${batch_no[idx] || 'N/A'}</td>
                        <td><strong>${q}</strong></td>
                        <td>${unit_code[idx] || '-'}</td>
                        <td>&#8377; ${unitPrice}</td>
                        <td>${parseFloat(tax[idx]||0).toFixed(2)} <small class="text-muted">(${parseFloat(tax_rate[idx]||0)}%)</small></td>
                        <td>${parseFloat(discount[idx]||0).toFixed(2)}</td>
                        <td><strong>&#8377; ${tot.toFixed(2)}</strong></td>
                    </tr>`;
                });
            }

            // Totals rows
            var totalTax      = parseFloat(sale[14]) || 0;
            var totalDiscount = parseFloat(sale[15]) || 0;
            var totalPrice    = parseFloat(sale[16]) || 0;
            var orderTax      = parseFloat(sale[17]) || 0;
            var orderTaxRate  = parseFloat(sale[18]) || 0;
            var orderDiscount = parseFloat(sale[19]) || 0;
            var shippingCost  = parseFloat(sale[20]) || 0;
            var grandTotal    = parseFloat(sale[21]) || 0;
            var paidAmount    = parseFloat(sale[22]) || 0;
            var dueAmount     = (grandTotal - paidAmount).toFixed(2);

            var totalsRows = `
            <tr style="background:#f8f6ff;">
                <td colspan="6" style="border-top:2px solid #e8e0ff;"><strong>Sub Total</strong></td>
                <td style="border-top:2px solid #e8e0ff;"><strong>${totalTax.toFixed(2)}</strong></td>
                <td style="border-top:2px solid #e8e0ff;"><strong>${totalDiscount.toFixed(2)}</strong></td>
                <td style="border-top:2px solid #e8e0ff;"><strong>&#8377; ${totalPrice.toFixed(2)}</strong></td>
            </tr>
            <tr>
                <td colspan="8" class="text-right text-muted small">Order Tax (${orderTaxRate}%)</td>
                <td>&#8377; ${orderTax.toFixed(2)}</td>
            </tr>
            <tr>
                <td colspan="8" class="text-right text-muted small">Order Discount</td>
                <td>&#8377; ${orderDiscount.toFixed(2)}</td>
            </tr>`;

            if (sale[29] && sale[29] !== 'null' && sale[29] !== '') {
                totalsRows += `<tr>
                    <td colspan="8" class="text-right text-muted small">Coupon [${sale[29]}]</td>
                    <td>&#8377; ${parseFloat(sale[30]||0).toFixed(2)}</td>
                </tr>`;
            }

            totalsRows += `
            <tr>
                <td colspan="8" class="text-right text-muted small">Shipping Cost</td>
                <td>&#8377; ${shippingCost.toFixed(2)}</td>
            </tr>
            <tr class="sd-grand-total-row">
                <td colspan="8"><strong>GRAND TOTAL</strong></td>
                <td><strong>&#8377; ${grandTotal.toFixed(2)}</strong></td>
            </tr>
            <tr>
                <td colspan="8" class="text-right" style="color:#059669;font-weight:600;">Paid Amount</td>
                <td style="color:#059669;font-weight:700;">&#8377; ${paidAmount.toFixed(2)}</td>
            </tr>
            <tr>
                <td colspan="8" class="text-right" style="color:#dc2626;font-weight:600;">Due Amount</td>
                <td style="color:#dc2626;font-weight:700;">&#8377; ${dueAmount}</td>
            </tr>`;

            var productTableHtml = `
            <div class="sd-section-title"><i class="dripicons-basket"></i> Products</div>
            <div style="overflow-x:auto;">
                <table class="sd-product-table">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Product</th>
                            <th>Batch No</th>
                            <th>Qty</th>
                            <th>Unit</th>
                            <th>Unit Price</th>
                            <th>Tax</th>
                            <th>Discount</th>
                            <th>Subtotal</th>
                        </tr>
                    </thead>
                    <tbody>${productRows}</tbody>
                    <tfoot>${totalsRows}</tfoot>
                </table>
            </div>`;

            // Fetch payments
            $.get("{{ url('sales/getpayment') }}/" + saleId, function(payData) {
                var pay_dates     = payData[0] || [];
                var pay_refs      = payData[1] || [];
                var paid_amounts  = payData[2] || [];
                var pay_methods   = payData[3] || [];
                var rec_amounts   = payData[9] || [];
                var acc_names     = payData[10] || [];

                var payRows = '';
                if (pay_refs && pay_refs.length > 0) {
                    $.each(pay_refs, function(i) {
                        payRows += `<tr>
                            <td>${i + 1}</td>
                            <td>${pay_refs[i]}</td>
                            <td>${pay_dates[i]}</td>
                            <td class="text-right">&#8377; ${parseFloat(rec_amounts[i]||0).toFixed(2)}</td>
                            <td class="text-right">&#8377; ${parseFloat(paid_amounts[i]||0).toFixed(2)}</td>
                            <td>${pay_methods[i]}</td>
                            <td>${acc_names[i] || '-'}</td>
                        </tr>`;
                    });
                } else {
                    payRows = '<tr><td colspan="7" class="text-center text-muted py-3">No Payment Records Found</td></tr>';
                }

                var paymentHtml = `
                <div class="sd-section-title"><i class="dripicons-card"></i> Payment Details</div>
                <div style="overflow-x:auto;">
                    <table class="sd-payment-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Reference No</th>
                                <th>Date</th>
                                <th>Rec. Amount</th>
                                <th>Paid Amount</th>
                                <th>Payment Mode</th>
                                <th>Account</th>
                            </tr>
                        </thead>
                        <tbody>${payRows}</tbody>
                    </table>
                </div>`;

                // Footer: notes, management
                var saleNote  = (sale[23] && sale[23] !== 'null') ? sale[23] : '-';
                var staffNote = (sale[24] && sale[24] !== 'null') ? sale[24] : '-';
                var createdBy = sale[26] || '-';
                var createdEmail = sale[27] || '';

                var footerHtml = `
                <div class="sd-section-title"><i class="dripicons-document"></i> Additional Information</div>
                <div class="row pb-3">
                    <div class="col-md-6 mb-3">
                        <div class="address-card bg-light">
                            <h6><i class="dripicons-document"></i> Notes</h6>
                            <p><strong>Sale Note:</strong><br>${saleNote}</p>
                            <p class="mb-0"><strong>Stickering Details:</strong><br>${staffNote}</p>
                        </div>
                    </div>
                    <div class="col-md-6 mb-3">
                        <div class="address-card bg-light">
                            <h6><i class="dripicons-user"></i> Management</h6>
                            <p><strong>Created By:</strong><br>${createdBy}</p>
                            <p class="text-muted small mb-0">${createdEmail}</p>
                        </div>
                    </div>
                </div>`;

                // Render everything at once
                $('#sale-body').html(headerHtml + productTableHtml + paymentHtml + footerHtml);

            }).fail(function() {
                $('#sale-body').html(headerHtml + productTableHtml + '<div class="alert alert-warning mt-3 mx-0">Could not load payment details.</div>');
            });

        }).fail(function(xhr) {
            $('#sale-body').html('<div class="alert alert-danger m-0">Failed to load product details (Status: ' + xhr.status + '). Please refresh and try again.</div>');
        });
    }
</script>
