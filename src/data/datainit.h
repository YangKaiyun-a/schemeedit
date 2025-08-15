#ifndef DATAINIT_H
#define DATAINIT_H
#include <QThread>

// 数据初始化的时候使用
class DataInit : public QObject {
    Q_OBJECT

public:
    DataInit()
    {

    };

public:
    // 设置单例
    static DataInit& GetInstance()
    {
        static DataInit m_DataInit;
        return m_DataInit;
    }
};

#endif  // DATAINIT_H
