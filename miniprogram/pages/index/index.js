const { normalizeTicket } = require('../../utils/ticketTemplate');

Page({
  data: {
    fileID: '',
    imagePath: '',
    loading: false,
    ticket: null,
    error: ''
  },

  async onChooseImage() {
    this.setData({ error: '' });

    const chooseRes = await wx.chooseMedia({
      count: 1,
      mediaType: ['image'],
      sourceType: ['album', 'camera']
    });

    const imagePath = chooseRes.tempFiles[0].tempFilePath;
    this.setData({ imagePath, loading: true, ticket: null });

    try {
      const cloudPath = `tickets/${Date.now()}-${Math.floor(Math.random() * 10000)}.jpg`;
      const uploadRes = await wx.cloud.uploadFile({
        cloudPath,
        filePath: imagePath
      });

      const fileID = uploadRes.fileID;
      this.setData({ fileID });

      const ocrRes = await wx.cloud.callFunction({
        name: 'ocrTicket',
        data: { fileID }
      });

      const ticket = normalizeTicket(ocrRes.result);
      this.setData({ ticket });
    } catch (error) {
      this.setData({
        error: error.message || '识别失败，请稍后再试'
      });
    } finally {
      this.setData({ loading: false });
    }
  }
});
