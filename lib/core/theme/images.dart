class Images {
  /// APP
  static const spinner = "assets/app/spinner.png";
  static const searchInactive = "assets/app/search-inactive.svg";
  static const search = "assets/app/search.svg";
  static const close = "assets/app/close.svg";
  static const back = "assets/app/back.svg";
  static const check = 'assets/app/check.svg';
  static const plus = 'assets/app/plus.svg';

  /// Auth screens images
  static const logo = 'assets/auth/logo.svg';
  static const wordMark = 'assets/auth/word_mark.svg';
  static const logoText = 'assets/auth/logo_text.svg';
  static const obscureText = 'assets/auth/obscure.svg';
  static const nonObscureText = 'assets/auth/non-obscure.svg';
  static const chevronRight = 'assets/auth/chevron_right.svg';
  static const chevronLeft = 'assets/auth/chevron_left.svg';
  static const arrowLeft = 'assets/auth/arrow_left.svg';
  static const arrowRight = 'assets/auth/arrow_right.svg';
  static const arrowTop = 'assets/jobs/arrow_top.svg';
  static const questionIcon = 'assets/auth/question_icon.svg';
  static const shareIcon = 'assets/auth/share_icon.svg';

  /// Bottom nav bar
  static const jobs = 'assets/bottom_nav_bar/jobs.svg';
  static const jobsActive = 'assets/bottom_nav_bar/jobs-active.svg';
  static const warehouses = 'assets/bottom_nav_bar/warehouses.svg';
  static const warehousesActive = 'assets/bottom_nav_bar/warehouses-active.svg';
  static const admin = 'assets/bottom_nav_bar/admin.svg';
  static const adminActive = 'assets/bottom_nav_bar/admin-active.svg';
  static const account = 'assets/bottom_nav_bar/account.svg';
  static const accountActive = 'assets/bottom_nav_bar/account-active.svg';
  static const backArrow = 'assets/bottom_nav_bar/back-arrow.svg';
  static const bell = 'assets/jobs/bell.svg';
  static const settings = 'assets/bottom_nav_bar/settings.svg';
  static const scanner = 'assets/bottom_nav_bar/scanner.svg';
  static const scannerActive = 'assets/bottom_nav_bar/scanner-active.svg';
  static const morHorz = 'assets/bottom_nav_bar/more-horz.svg';
  static const morHorzActive = 'assets/bottom_nav_bar/more-horz-active.svg';

  /// Warehouses
  static const titleActiveIcon = 'assets/warehouses/title-active-icon.svg';
  static const sliderActivate = 'assets/warehouses/slider-activate.svg';
  static const titlePauseIcon = 'assets/warehouses/title-pause-icon.svg';
  static const location = 'assets/warehouses/location.svg';
  static const person = 'assets/warehouses/person.svg';
  static const pause = 'assets/warehouses/pause.svg';
  static const home = 'assets/warehouses/home.svg';
  static const pauseDetail = 'assets/warehouses/pause-detail.svg';
  static const activate = 'assets/warehouses/activate.svg';
  static const verticalDots = 'assets/warehouses/vertical-dots.svg';
  static const delete = 'assets/warehouses/delete.svg';
  static const clear = 'assets/warehouses/clear.svg';
  static const firstPage = 'assets/warehouses/first-page.svg';
  static const prevPage = 'assets/warehouses/prev-page.svg';
  static const nextPage = 'assets/warehouses/next-page.svg';
  static const lastPage = 'assets/warehouses/last-page.svg';
  static const v7IconInfo = 'assets/jobs/v7_icon_info.svg';
  static const success = 'assets/jobs/success.svg';

  static const alcoholCert = 'assets/warehouses/certs_icons/alcohol.svg';
  static const bondedCert = 'assets/warehouses/certs_icons/bonded.svg';
  static const foodCert = 'assets/warehouses/certs_icons/food.svg';
  static const ftzCert = 'assets/warehouses/certs_icons/ftz.svg';
  static const gdpCert = 'assets/warehouses/certs_icons/gdp.svg';
  static const hazmatCert = 'assets/warehouses/certs_icons/hazmat.svg';
  static const medicalCert = 'assets/warehouses/certs_icons/medical.svg';
  static const militaryCert = 'assets/warehouses/certs_icons/military.svg';
  static const organicCert = 'assets/warehouses/certs_icons/organic.svg';
  static const tsaCert = 'assets/warehouses/certs_icons/tsa.svg';

  static getCertImage(String cert) {
    switch (cert) {
      case "Alcohol":
        return alcoholCert;
      case "Food Grade":
        return foodCert;
      case "Hazmat":
        return hazmatCert;
      case "Food (AIB)":
        return foodCert;
      case "Organic":
        return organicCert;
      case "Medical":
        return medicalCert;
      case "Foreign Trade Zone (FTZ)":
        return ftzCert;
      case "TSA Approved":
        return tsaCert;
      case "MIlitary":
        return militaryCert;
      case "Bonded":
        return bondedCert;
      case "GDP":
        return gdpCert;
    }
  }

  // static const boxes = 'assets/warehouses/details/boxes.svg';
  // static const check = 'assets/warehouses/details/check.svg';
  // static const ferry = 'assets/warehouses/details/ferry.svg';
  // static const rightLeft = 'assets/warehouses/details/right-left.svg';
  // static const shuffle = 'assets/warehouses/details/shuffle.svg';
  // static const toiletPaper = 'assets/warehouses/details/toilet-paper.svg';
  // static const trailer = 'assets/warehouses/details/trailer.svg';
  // static const trash = 'assets/warehouses/details/trash.svg';
  // static const truckRampBox = 'assets/warehouses/details/truck-ramp-box.svg';
  // static const warehouse = 'assets/warehouses/details/warehouse.svg';
  // static const wrench = 'assets/warehouses/details/wrench.svg';
  // static const chevronDown = 'assets/warehouses/details/chevron-down.svg';
  // static const upload = 'assets/warehouses/details/upload.svg';
  // static const fileExcel = 'assets/warehouses/details/file-excel.svg';

  static const email = 'assets/warehouses/email.svg';
  static const phone = 'assets/warehouses/phone.svg';
  static const trash = 'assets/warehouses/trash.svg';
  static const chevronDown = 'assets/warehouses/chevron-down.svg';
  static const chevronUp = 'assets/warehouses/chevron-up.svg';
  static const deleteWarehouse = 'assets/warehouses/delete-warehouse.svg';
  static const editWarehouse = 'assets/warehouses/edit-warehouse.svg';
  static const question = 'assets/warehouses/question.svg';
  static const exclamation = 'assets/warehouses/exclamation.svg';
  static const info = 'assets/warehouses/info.svg';
  static const switcher = 'assets/warehouses/switch.svg';
  static const fileExcel = 'assets/warehouses/fileExcel.svg';
  static const upload = 'assets/warehouses/upload.svg';

  /// services
  static const crossDocking = 'assets/warehouses/services/cross-docking.svg';
  static const disposal = 'assets/warehouses/services/disposal.svg';
  static const drayage = 'assets/warehouses/services/drayage.svg';
  static const finalMile = 'assets/warehouses/services/final-mile.svg';
  static const reworkRestack = 'assets/warehouses/services/rework-restack.svg';
  static const storage = 'assets/warehouses/services/storage.svg';
  static const transloading = 'assets/warehouses/services/transloading.svg';
  static const palletization = 'assets/warehouses/services/palletization.svg';
  static const yardStorage = 'assets/warehouses/services/yard-storage.svg';
  static const shrinkWrap = 'assets/warehouses/services/shrink-wrap.svg';
  static const handling = 'assets/warehouses/services/handling.svg';
  static const dash = 'assets/warehouses/services/dash.svg';
  static const aq = 'assets/warehouses/services/aq.svg';
  static const other = 'assets/warehouses/services/other.svg';

  /// Jobs
  static const bespinLogo = 'assets/jobs/bespin_logo.png';
  static const messages = 'assets/jobs/messages.svg';
  static const message = 'assets/jobs/message.svg';
  static const v6Icon = 'assets/jobs/v6_icon.svg';
  static const v6IconLock = 'assets/jobs/v6_icon_lock.svg';
  static const v7Icon = 'assets/jobs/v7_icon.svg';
  static const switchVert = 'assets/jobs/switch_vert.svg';
  static const arrowRightIos = 'assets/jobs/arrow_right_ios.svg';
  static const block = 'assets/jobs/block.svg';
  static const filter = 'assets/jobs/filter.svg';
  static const sort = 'assets/jobs/sort.svg';
  static const plusCircle = 'assets/jobs/plus_circle.svg';
  static const uploadIcon = 'assets/jobs/upload_icon.svg';
  static const pdf = 'assets/jobs/pdf.svg';
  static const pdfIcon = 'assets/jobs/pdf_icon.svg';
  static const distantIcon = 'assets/jobs/distant_icon.svg';
  static const exclamationmarkCircle = 'assets/jobs/exclamationmark_circle.svg';
  static const accepedIcon = 'assets/jobs/acceped_icon.svg';
  static const share = 'assets/jobs/share.svg';
  static const x = 'assets/jobs/x.svg';
  static const file = 'assets/jobs/file.svg';
  static const uploadI = 'assets/jobs/upload.svg';
  static const costAdjustmentIcon = 'assets/jobs/cost_adjustment_icon.svg';
  static const costAdjHistoryIcon = 'assets/jobs/cost_adj_history_icon.svg';
  static const completeService = 'assets/jobs/complete_service.svg';
  static const pending = 'assets/jobs/pending.svg';
  static const markPickedUp = 'assets/jobs/mark_picked_up.svg';
  static const markPickedUpBig = 'assets/jobs/mark_picked_up_big.svg';
  static const complatedPayment = 'assets/jobs/complated_payment.svg';
  static const exclamationTriangle = 'assets/jobs/exclamation-triangle.svg';
  static const warning = 'assets/jobs/v7_icon_warning.svg';

  // Warehouses Jobs
  static const pallet = 'assets/warehouses/jobs/pallet.svg';
  static const calendar = 'assets/warehouses/jobs/calendar.svg';
  static const locationPoint = 'assets/warehouses/jobs/location-point.svg';
  static const chevronBlueDown = 'assets/warehouses/jobs/chevronBlueDown.svg';
  static const emailOutlined = 'assets/warehouses/email-outlined.svg';
  static const phoneOutlined = 'assets/warehouses/phone-outlined.svg';
  static const hash = 'assets/warehouses/jobs/hash.svg';
  static const dateCalendar = 'assets/warehouses/jobs/date_calendar.svg';

  /// Additional details
  static const alcohol = 'assets/warehouses/additional_details/alcohol.svg';
  static const alcoholSelected =
      'assets/warehouses/additional_details/alcohol-selected.svg';
  static const bonded = 'assets/warehouses/additional_details/bonded.svg';
  static const bondedSelected =
      'assets/warehouses/additional_details/bonded-selected.svg';
  static const foodAIB = 'assets/warehouses/additional_details/food-aib.svg';
  static const foodAIBSelected =
      'assets/warehouses/additional_details/food-aib-selected.svg';
  static const foodGrade =
      'assets/warehouses/additional_details/food-grade.svg';
  static const foodGradeSelected =
      'assets/warehouses/additional_details/food-grade-selected.svg';
  static const ftz = 'assets/warehouses/additional_details/ftz.svg';
  static const ftzSelected =
      'assets/warehouses/additional_details/ftz-selected.svg';
  static const gdp = 'assets/warehouses/additional_details/gdp.svg';
  static const gdpSelected =
      'assets/warehouses/additional_details/gdp-selected.svg';
  static const hazmat = 'assets/warehouses/additional_details/hazmat.svg';
  static const hazmatSelected =
      'assets/warehouses/additional_details/hazmat-selected.svg';
  static const medical = 'assets/warehouses/additional_details/medical.svg';
  static const medicalSelected =
      'assets/warehouses/additional_details/medical-selected.svg';
  static const military = 'assets/warehouses/additional_details/military.svg';
  static const militarySelected =
      'assets/warehouses/additional_details/military-selected.svg';
  static const organic = 'assets/warehouses/additional_details/organic.svg';
  static const organicSelected =
      'assets/warehouses/additional_details/organic-selected.svg';
  static const TSAApproved =
      'assets/warehouses/additional_details/tsa-approved.svg';
  static const TSAApprovedSelected =
      'assets/warehouses/additional_details/tsa-approved-selected.svg';

  static const boxes = 'assets/warehouses/details/boxes.svg';
  static const ferry = 'assets/warehouses/details/ferry.svg';
  static const rightLeft = 'assets/warehouses/details/right-left.svg';
  static const shuffle = 'assets/warehouses/details/shuffle.svg';
  static const toiletPaper = 'assets/warehouses/details/toilet-paper.svg';
  static const trailer = 'assets/warehouses/details/trailer.svg';

  // static const trash = 'assets/warehouses/details/trash.svg';
  static const truckRampBox = 'assets/warehouses/details/truck-ramp-box.svg';
  static const warehouse = 'assets/warehouses/details/warehouse.svg';
  static const wrench = 'assets/warehouses/details/wrench.svg';
  // static const chevronDown = 'assets/warehouses/details/chevron-down.svg';
  // static const upload = 'assets/warehouses/details/upload.svg';
  // static const fileExcel = 'assets/warehouses/details/file-excel.svg';
}
