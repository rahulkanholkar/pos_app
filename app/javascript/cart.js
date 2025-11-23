// app/javascripts/cart.js
$(document).on("turbolinks:load", function () {
  function refreshMiniCart() {
    $.get("/cart", function (html) {
      $("#mini-cart-contents").html($(html).find("#mini-cart-ajax").html());
    });
  }

  // add to cart via remote forms
  $(document).on("ajax:success", "form.button_to", function (e, data) {
    refreshMiniCart();
    showToast("Added to cart");
  });

  // Scan button
  $("#scan-btn").on("click", function (e) {
    var code = $("#barcode-input").val();
    $.post("/cart/scan", { barcode: code, authenticity_token: AUTH_TOKEN })
      .done(function (resp) {
        refreshMiniCart();
        showToast("Product added");
      })
      .fail(function (xhr) {
        showToast(xhr.responseJSON.error || "Not found", true);
      });
  });

  function showToast(message, isError) {
    var alertClass = isError ? "alert-danger" : "alert-success";
    var $a = $('<div class="alert ' + alertClass + '">' + message + "</div>");
    $(".container").prepend($a);
    setTimeout(function () {
      $a.fadeOut(function () {
        $a.remove();
      });
    }, 2500);
  }
});
