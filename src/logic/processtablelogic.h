#ifndef PROCESSTABLELOGIC_H
#define PROCESSTABLELOGIC_H

#include <QDir>
#include <QObject>

#include "data/db/workflowtable.h"
#include "data/table/tablehandle.h"

// 用于流程中的表格操作
class ProcessTableLogic : public TableHandle {
    Q_OBJECT

public:
    explicit ProcessTableLogic(QObject* parent = nullptr);
    ~ProcessTableLogic();

    enum ProcessingParamEnum
    {
        Add,
        Update
    };
    Q_ENUM(ProcessingParamEnum)

    Q_PROPERTY(int num READ getNum WRITE setNum NOTIFY numChanged)
    Q_PROPERTY(int page READ getPage WRITE setPage NOTIFY pageChanged)
    Q_PROPERTY(QVariantMap processTableMap READ getProcessTableMap WRITE setProcessTableMap NOTIFY processTableMapChanged)
    Q_PROPERTY(QString queryStr READ getQueryStr WRITE setQueryStr NOTIFY queryStrChanged)

public:
    Q_INVOKABLE QVariantMap importFile(QUrl path);  // 导入文件
    Q_INVOKABLE QVariantMap exportFile(QString e_name, QVariantMap nowRowData, QUrl path);  // 导出文件
    Q_INVOKABLE QVariantMap
    getProcessTable(QString e_name);                // 获取表中的某个文件的内容
    Q_INVOKABLE QVariantMap update(QString e_name, QVariantMap map);
    Q_INVOKABLE QVariantMap remove(QString index);  // 删除指定的数据
    Q_INVOKABLE QVariantMap add(QVariantMap map);   // 添加指定的数据

    Q_INVOKABLE bool judgeNameSame(QString name);   // 判断文件名是否存在

    Q_INVOKABLE QVariantMap getProcessTableLists();  // 获取表中的list

    int getNum() const;
    void setNum(int newNum);

    int getPage() const;
    void setPage(int newPage);

    void setProcessTableMap(const QVariantMap& newProcessTableMap);
    QVariantMap getProcessTableMap();

    QString getQueryStr() const;
    void setQueryStr(const QString& newQueryStr);

signals:
    void numChanged();
    void pageChanged();
    void processTableMapChanged();
    void queryStrChanged();
    void popupWindow(bool status, QString str);

private slots:
    void dataSolt();

private:
    int getPageNum(int num);  // 获取可分页的个数
    QVariantMap generateTableJson(QJsonDocument doc,
                                  int index);  // 生成对应的数据表内容
    QVariantMap returnInfo(bool, QString);     // 返回信息

    QVariantMap processingParameter(QVariantMap map,
                                    ProcessingParamEnum type);  // 处理参数

    QString converToFileJson(QString e_name,
                             QVariantMap nowRowData);  // 将数据转化成文件中的数据

private:
    WorkFlowTable* W;
    QVariantMap processTableMap;
    int page;
    int num = W->getCount();
    QString queryStr = "";  // 默认走空
    bool isImport = false;
};

#endif  // PROCESSTABLELOGIC_H
