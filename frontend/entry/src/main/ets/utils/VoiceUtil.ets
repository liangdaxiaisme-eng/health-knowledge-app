/**
 * 语音识别工具类 - ArkTS 兼容版本
 * 使用 @kit.CoreSpeechKit 进行语音识别
 */
import { speechRecognizer } from '@kit.CoreSpeechKit';
import { BusinessError } from '@kit.BasicServicesKit';

export class VoiceUtil {
  private static isListening: boolean = false;

  /**
   * 检查语音识别是否可用
   */
  static isAvailable(): boolean {
    try {
      const isSupport = speechRecognizer.isAvailable();
      return isSupport;
    } catch (err) {
      console.error('语音识别不可用:', err);
      return false;
    }
  }

  /**
   * 开始语音识别
   * @param onResult 识别结果回调
   * @param onError 错误回调
   * @param onEnd 识别结束回调
   */
  static startListening(
    onResult: (text: string) => void,
    onError: (errMsg: string) => void,
    onEnd: () => void
  ): void {
    if (this.isListening) {
      onError('正在识别中，请稍候');
      return;
    }

    this.isListening = true;

    try {
      // 创建语音识别实例
      const recognizer = speechRecognizer.createRecognizer();

      // 设置识别参数
      const startParams: speechRecognizer.StartParams = {
        language: 'zh-CN',
        offlineMode: false,
        punctuation: true
      };

      // 注册识别结果回调
      recognizer.on('result', (result: speechRecognizer.SpeechRecognitionResult) => {
        if (result.result !== undefined && result.result !== '') {
          onResult(result.result);
        }
      });

      // 注册错误回调
      recognizer.on('error', (err: BusinessError) => {
        this.isListening = false;
        onError('语音识别错误: ' + err.message);
      });

      // 注册结束回调
      recognizer.on('end', () => {
        this.isListening = false;
        onEnd();
      });

      // 开始识别
      recognizer.startListening(startParams).then(() => {
        console.info('语音识别已启动');
      }).catch((err: BusinessError) => {
        this.isListening = false;
        onError('启动语音识别失败: ' + err.message);
      });

    } catch (err) {
      this.isListening = false;
      onError('语音识别初始化失败');
    }
  }

  /**
   * 停止语音识别
   */
  static stopListening(): void {
    this.isListening = false;
  }

  /**
   * 获取当前状态
   */
  static getIsListening(): boolean {
    return this.isListening;
  }
}
