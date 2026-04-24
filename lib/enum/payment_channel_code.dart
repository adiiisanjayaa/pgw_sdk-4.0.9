/*
 * Created by DavidBilly PK on 26/5/23.
 */
class PaymentChannelCode {

  static const category = _Category();
  static const group = _Group();
  static const channel = _Channel();
  static const agent = _Agent();
  static const agentChanel = _AgentChanel();
}

class _Category {

  const _Category();
  final String globalCardPayment = 'GCARD';
  final String localCardPayment = 'LCARD';
  final String localCardInstallmentPaymentPlan = 'LCARDIPP';
  final String digitalPayment = 'DPAY';
  final String qrPayment = 'QR';
  final String webPayment = 'WEBPAY';
  final String selfServiceMachine = 'SSM';
  final String payAtCounter = 'COUNTER';
  final String internetBanking = 'IMBANK';
  final String globalBuyNowPayLater = 'GBNPL';
  final String deepLinkPayment = 'DEEPLINK';
  final String onlineDirectDebit = 'ODD';
  final String digitalCurrency = 'DCURRENCY';
}

class _Group {

  const _Group();
  final String creditCard = 'CC';
  final String proprietaryCard = 'PCC';
  final String globalInstallmentPaymentPlan = 'IPP';
  final String localInstallmentPaymentPlan = 'LIPP';
  final String globalThirdPartyPayment = 'GTPTY';
  final String localThirdPartyPayment = 'LTPTY';
  final String eWalletPayment = 'EWALLET';
  final String masterPass = 'MPASS';
  final String qrCodePayment = 'QRC';
  final String cardSchemeQRPayment = 'CSQR';
  final String thaiQRPayment = 'THQR';
  final String singaporeQRPayment = 'SGQR';
  final String webPayment = 'WEBPAY';
  final String automatedTellerMachine = 'ATM';
  final String kiosk = 'KIOSK';
  final String bankCounter = 'BCTR';
  final String overTheCounter = 'OTCTR';
  final String internetBanking = 'IBANK';
  final String buyNowPayLater = 'BNPL';
  final String cardWalletPayment = 'CWALLET';
  final String deepLinkPayment = 'DEEPLINK';
  final String cardLoyaltyPointPayment = 'CLOYALTY';
  final String onlineDirectDebit = 'ODD';
  final String cryptoCurrency = 'CRYPTO';
}

class _Channel {

  const _Channel();
  final String linePay = 'LINE';
  final String momoWallet = 'MOMO';
  final String shopeePay = 'SHPPAY';
  final String macauPassPay = 'MACAUPASS';
  final String macauPassAlipay = 'MPALIPAY';
  final String macauPassWeChatPay = 'MPWECHAT';
  final String oneTwoThree = '123';
  final String cardLoyaltyPointPayment = 'CLOYALTY';
  final String applePay = 'APPLEPAY';
  final String googlePay = 'GOOGLEPAY';
  final String zaloPay = 'ZALOPAY';
  final String tripleAWallet = 'TRIPLEA';
}

class _Agent {

  const _Agent();
  final String singaporeDBS = 'SGDBS';
}

class _AgentChanel {

  const _AgentChanel();
  final String webPayment = 'WEBPAY';
  final String automatedTellerMachine = 'ATM';
  final String kiosk = 'KIOSK';
  final String bankCounter = 'BANKCOUNTER';
  final String overTheCounter = 'OVERTHECOUNTER';
  final String internetBanking = 'IBANKING';
  final String deepLinkPayment = 'DEEPLINK';
  final String onlineDirectDebit = 'ODD';
}