module.exports = {
    // 其他配置项...
  
    chainWebpack: config => {
      // 添加 PDF 文件处理规则
      config.module
        .rule('pdf')
        .test(/\.(pdf)$/)
        .use('url-loader')
        .loader('url-loader')
        .options({
          limit: 8192,
          name: 'pdf/[name].[hash:8].[ext]'
        });
    }
  };
  