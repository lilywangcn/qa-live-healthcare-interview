import { createI18n } from 'vue-i18n';
import zhCN from './locales/zh-CN';
import enUS from './locales/en-US';

const messages = {
  'zh-CN': zhCN,
  'en-US': enUS
};

const i18n = createI18n({
  locale: localStorage.getItem('language') || 'zh-CN', // 从本地存储获取语言，默认中文
  fallbackLocale: 'zh-CN',
  messages
});

export default i18n;