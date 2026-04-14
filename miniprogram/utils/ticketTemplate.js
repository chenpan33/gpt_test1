function normalizeTicket(data = {}) {
  return {
    ticketType: data.ticketType || '未识别票据类型',
    amount: data.amount || '0.00',
    date: data.date || '未知日期',
    merchant: data.merchant || '未知商户',
    ticketNo: data.ticketNo || '未知票号'
  };
}

module.exports = {
  normalizeTicket
};
