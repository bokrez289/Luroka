package io.flutter.plugins.inapppurchase;

import androidx.annotation.NonNull;
import io.flutter.embedding.engine.plugins.FlutterPlugin;

/**
 * Keeps Flutter's generated registrant valid in Amazon builds, which do not
 * offer in-app purchases and must not package Google Play Billing.
 */
public final class InAppPurchasePlugin implements FlutterPlugin {
  @Override
  public void onAttachedToEngine(@NonNull FlutterPluginBinding binding) {}

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {}
}
