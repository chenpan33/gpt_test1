const cloud = require('wx-server-sdk');
const tencentcloud = require('tencentcloud-sdk-nodejs');

cloud.init({ env: cloud.DYNAMIC_CURRENT_ENV });

const OcrClient = tencentcloud.ocr.v20181119.Client;

exports.main = async (event) => {
  const { fileID } = event;
  if (!fileID) {
    throw new Error('缺少 fileID');
  }

  const fileRes = await cloud.downloadFile({ fileID });
  const imageBase64 = fileRes.fileContent.toString('base64');

  const client = new OcrClient({
    credential: {
      secretId: process.env.TC_SECRET_ID,
      secretKey: process.env.TC_SECRET_KEY
    },
    region: 'ap-guangzhou',
    profile: {
      httpProfile: {
        endpoint: 'ocr.tencentcloudapi.com'
      }
    }
  });

  const ocrData = await client.RecognizeGeneralInvoice({
    ImageBase64: imageBase64
  });

  const words = (ocrData.MixedInvoiceItems || []).reduce((acc, cur) => {
    if (cur.Name && cur.Value) {
      acc[cur.Name] = cur.Value;
    }
    return acc;
  }, {});

  return {
    ticketType: words['发票类型'] || '通用票据',
    amount: words['小写金额'] || words['金额'] || '',
    date: words['开票日期'] || words['日期'] || '',
    merchant: words['销售方名称'] || words['商户'] || '',
    ticketNo: words['发票号码'] || words['票号'] || ''
  };
};
