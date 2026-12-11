/// Centralized Google Drive File IDs and direct CDN URLs for portfolio assets.
///
/// Folder: https://drive.google.com/drive/folders/18OX69EwPQW1DfhbmF-P0rcDcfeyNzLJO
abstract final class PortfolioAssetUrls {
  /// Builds a CORS-friendly direct image URL for a publicly shared Google Drive file.
  static String driveImageUrl(String fileId, {int width = 1600}) =>
      'https://lh3.googleusercontent.com/d/$fileId=w$width';

  /// Returns the Google Drive direct URL for a known asset key, or `null` if unmapped.
  static String? resolve(String assetPath) {
    if (assetPath.startsWith('http://') || assetPath.startsWith('https://')) {
      return assetPath;
    }
    final fileId = _fileIds[assetPath];
    return fileId == null ? null : driveImageUrl(fileId);
  }

  /// Resume PDF hosted on Google Drive (public view & download URLs).
  static const String resumePdfFileId = '1KrGnnDXVkPGW5h5po7BldBqy0QRuVWLK';
  static const String resumePdfViewUrl =
      'https://drive.google.com/file/d/$resumePdfFileId/view?usp=sharing';
  static const String resumePdfDownloadUrl =
      'https://drive.google.com/uc?export=download&id=$resumePdfFileId';

  static const Map<String, String> _fileIds = {
    'assets/images/profile_photo.jpg': '14tkVRhJxQXIU9kDX2dCIInmI7sCD1sM4',
    'assets/images/projects/bigsuccess_home_coding.webp': '1y5JvBj0xpm7k3h9yhiwKaxGGDWTNzSn-',
    'assets/images/projects/bigsuccess_home_english.webp': '1vwAHDDuGG5rGsWOHLM1u_BZIMEjw60-_',
    'assets/images/projects/bigsuccess_otp.webp': '1WTlrCuw4tJ9-Zllhl-OMLBjP7q6q4yD4',
    'assets/images/projects/bigsuccess_signin.webp': '13BNvKzGHIaW1tjGpWwbYclYj6exDf4Xl',
    'assets/images/projects/bigsuccess_top_courses.webp': '1MeiKu3P-IfdaGQkIhd4IlvzYoxdxJ8aK',
    'assets/images/projects/bigsuccess_verify_number.jpg': '19djndeajqmFwdG7P43x_6NkeCbbl3yZx',
    'assets/images/projects/finerp_capture_face.png': '1LbFJBNSUb2nWGD0AqNUSfDL0657lD9Gs',
    'assets/images/projects/finerp_face_recognition.jpg': '1A_fyBvhtrHbKuz2YiMPq9-JE2ce0r1Z_',
    'assets/images/projects/finerp_pin_capture.jpg': '1WP3L5hwp_mb2u8KHX1KFFLsU4_TjmIw6',
    'assets/images/projects/finerp_welcome_modal.jpg': '1Wfz2ec7qhk-OH8XrbltXTdkqohRURX7a',
    'assets/images/projects/inching_drawer.jpg': '1g4LUyo6VzJWP99qGry2cVEy3T3nCHATv',
    'assets/images/projects/inching_goal_detail.png': '1wd4iYHHNV4Rfv01EaWRdCjhh0ulg-4g9',
    'assets/images/projects/inching_home.png': '1KEKmFtFcgnvAqXuZws0t9lZgJXTMuqOM',
    'assets/images/projects/inching_login.png': '1qK5igLs62EXtsQ7sarljUw_Gs43jlzOa',
    'assets/images/projects/inching_splash.png': '10MVPI4fF4Sy0QD8wXoUDTJvsmEEVV8Y_',
    'assets/images/projects/khatu_repair_details_list.png': '1rFX8YAdwXHjStzUFfp7A6srTum1FbQzG',
    'assets/images/projects/khatu_repair_home.jpg': '1GO4oZZmWk-ohI7KsNQHJGSIgKfy9qSi6',
    'assets/images/projects/khatu_repair_service_details.jpg': '1F-TvLg72Sul1xpTYIJlNBtbFC92huPCl',
    'assets/images/projects/khatu_repair_welcome.jpg': '1F1FPTyXKBckiO72CfJaQvldEFT_DjVTT',
    'assets/images/projects/souqkit_cart.png': '1ie8W-9YPy6ViPGK42KOHrpxT0EPbBhxs',
    'assets/images/projects/souqkit_favourites.png': '1JL1GOd3qQfBT4f5HCRW78kSVP-H1aS0Y',
    'assets/images/projects/souqkit_home.png': '1qu-dqRoyYQJCLvbc3Uop5LbxQvcLt-yQ',
    'assets/images/projects/souqkit_login.png': '1y6dcpAct33f2PEVit9lSjL8OgOv1IQ_x',
    'assets/images/projects/souqkit_product_detail.png': '198hj0LBz0waPmRrkwThNqgWf-yxnZaBp',
    'assets/images/projects/souqkit_splash.png': '1IGVEn0Zje1JlJHjOvvMOxxDe8aZ0ul11',
    'assets/images/projects/tourpothy_feed.jpg': '1QcpFG-t9O9otoFBjK0rebv_pye40MRhE',
    'assets/images/projects/tourpothy_interests.jpg': '1p8Cub34nPnKNCCOlu99a3Vp17C2RBF1u',
    'assets/images/projects/tourpothy_login.png': '1OjdzYAyryVaHHUiEEoOIke3V4NJUqMUo',
    'assets/images/projects/tourpothy_splash.png': '11ryDAdNmo5mbu4pcQAtjh9cxIN2rVOCU',
    'assets/images/projects/tutortod_account_type.jpg': '1Aq0Ot40StXP1ClWAu3iwPOiRa7TxA6QF',
    'assets/images/projects/tutortod_otp.jpg': '1cibCHIWrYrUv-wf8OZ7tAWp5XKeZ8wYw',
    'assets/images/projects/tutortod_phone_login.jpg': '1MYy09Hw99uV9aI7mpgAHEVtk7jAtqvEe',
    'assets/images/projects/unipharma_home.jpg': '1Iu5smGPi2O9FMWHuylDR5mhaRIRvynEl',
    'assets/images/projects/unipharma_mobile_dashboard.jpg': '1Vw8ruenO53vB6LAt9rFa73WCVC2U8Kng',
    'assets/images/projects/unipharma_mobile_language.png': '1kAmKayHuxd5K9u7qMtVnGapB_JU_VdDP',
    'assets/images/projects/unipharma_mobile_login.png': '1bS5n_y0ClawUous3GH_olqRXIL8RG5PO',
    'assets/images/projects/unipharma_mobile_onboarding_health.jpg': '1sr9Hm3ZD2UBwKem_ubYq_RCoTGeZvpAk',
    'assets/images/projects/unipharma_mobile_onboarding_rely.jpg': '17Le_spS3QeXePop9wp94xr1neak0Gw6R',
    'assets/images/projects/unipharma_mobile_sales_return.png': '1N7ZSSsiggtIZqMzHOaypX8oF2Kt-Hx7V',
    'assets/images/projects/unipharma_sales_return.jpg': '18vGtmNq8fJOHOa8zhmH6M5wgPqR2FFu6',
    'assets/images/projects/unipharma_web_dashboard.png': '1tkv8bPV7VstyP4hlPckg5NFgxKeT2Cjg',
    'assets/images/projects/unipharma_web_language.png': '1DJy6YwVSOojSE3imSGrXCrcFioDcFnKo',
    'assets/images/projects/unipharma_web_login.png': '1KT6A5jrKIUWPINeo7KswqEI0iZql68n3',
    'assets/images/projects/unipharma_web_online_order.png': '1Bdm9l0qeNvV-QwJatKAzNuZXpZYkVfUu',
    'assets/images/projects/unipharma_web_review.jpg': '1guDTnecQVDLDWwplja0w7BzonnTtxQzR',
    'assets/images/projects/unipharma_web_sales_return.png': '1eeBXzn23U2Jddo4xcY0Muq57jG42ZcTT',
    'assets/images/projects/valezo_driver_home.png': '1z_LnRlzM3h1LGqiqm71krcl3RobSHs8l',
    'assets/images/projects/valezo_driver_invitations.png': '1V_j1mXCbp0pBcJWAzzjW8vJZwZqLFyk-',
    'assets/images/projects/valezo_driver_location.jpg': '1HWGiwYws0DomXcOSnwBXwR1D6txbXNKe',
    'assets/images/projects/valezo_driver_login.png': '16O2mFUUQrimWXmQYQioGxMHOCrq-Z2bi',
    'assets/images/projects/valezo_driver_profile.png': '11_bOX8zURTZW5jWEMYKlaLC2XAcuhpL1',
    'assets/images/projects/valezo_home.jpg': '1wMh4JdhTS7ZG6nLhYHNUTfmFVt7JWxas',
    'assets/images/projects/valezo_login.jpg': '1PfNksuyPxyeooSdIf5qaFJETVxAVN35D',
    'assets/images/projects/valezo_onboarding_parking.jpg': '1CmHZR0LKHl5ucFq6kHHj6I808Ws2d92y',
    'assets/images/projects/valezo_onboarding_track.jpg': '1izq1TRgSpshuaTWnhYzt1iX51YQsbURv',
    'assets/images/projects/valezo_parking_details.jpg': '1L5cXklEevacoGroLT1qkceOUpKvBjg-W',
    'assets/images/projects/valezo_partner_dashboard.png': '1-5uuT03ba9FaEnbXt7cP2COFzRrM2e98',
    'assets/images/projects/valezo_partner_destinations.png': '1do648ZO9GyjhwFMXu_XM8FVWWfIbJKtm',
    'assets/images/projects/valezo_partner_drivers.jpg': '1xhY7hZ9S-9KLVCmoXXNByG62fmiciXSh',
    'assets/images/projects/valezo_partner_home.jpg': '1T-I6BYy2lTtoZx3UXAicEm44QUPtMn88',
    'assets/images/projects/valezo_partner_invitation.png': '1m3ahfcv9Ef569VJoW_Sgd9gs3UDI_YhQ',
    'assets/images/projects/valezo_partner_portal.jpg': '17TXXmv_HEIjoIt4Qvc0OL_XXzHhOtJC9',
    'assets/images/projects/valezo_partner_profile.jpg': '1Ww0BO2JE53DRnCgY8r6vwg6LzOdjeZld',
    'assets/images/projects/valezo_partner_switcher.png': '1PRZnfOnokD3hVH0SYIYwQS0ulBrOgkW7',
    'assets/images/projects/valezo_profile.png': '1pRNTx6jR4GfcPa_lp8r4rTnXW0-KAx14',
    'assets/images/projects/valezo_review.jpg': '1puzIt2yyN0sGOUrz8ayFRAtdjyTLHq9v',
    'assets/images/projects/valezo_splash.png': '1OzSlmx9zTujIdAfbK10mqZff2pPyzP-c',
    'assets/images/projects/wonderful_dashboard.jpg': '1Fc3G1GpiytwgnHRdnocU5ARTRZqonxSd',
    'assets/images/projects/wonderful_face_camera.jpg': '1E9NPT2KC0hMaPc_DZi8QQt_aSEdLwE-m',
    'assets/images/projects/wonderful_face_required.png': '1dnupZQ86PIsfAWc_lKAKUp9i2Xgtth1A',
    'assets/images/projects/wonderful_history.jpg': '1l5b3DKQmTpVmEIqr__9e8gP_9tcqSbAX',
    'assets/images/projects/wonderful_login.png': '1aJHdhTlBfMHWrUvZPalek9_cDbiYhxUK',
    'assets/images/projects/wonderful_splash.jpg': '1CTmi0rfres5y4pwsi19M9kUPHzNQYyhB',
  };
}
