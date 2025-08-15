#ifndef PARAMDATALOGIC_H
#define PARAMDATALOGIC_H

#include <QFile>
#include <QJsonDocument>
#include <QObject>
#include <QTextStream>

class ParamDataLogic : public QObject {
    Q_OBJECT
    Q_PROPERTY(bool writeFileStatus READ getWriteFileStatus WRITE setWriteFileStatus NOTIFY writeFileStatusChanged)

public:
    explicit ParamDataLogic(QObject *parent = nullptr);

    enum DataTypeEnum {
        storage,            // 板位数据
        material,           // 用料数据
        blowStrategy,       // 策略
        sprayStrategy,      // 喷液
        imbibingStrategy,   // 吸液
        magnenticStrategy,  // 吸磁策略
        shakerStrategy,     // 震荡策略
        pcrScheme,          // pcr方案
        tableData,          // 台面数据
        globalTableData,    // 台面
        materialKB,         // 材料的KB值
    };
    Q_ENUM(DataTypeEnum);

    enum LayoutType
    {
        Single,  // 单行
        Double,  //  双行
    };
    Q_ENUM(LayoutType);

signals:
    void writeFileStatusChanged();

public:
    Q_INVOKABLE QVariantList getProcessData(ParamDataLogic::DataTypeEnum type,
                                            QString arg) const;

    Q_INVOKABLE void updateDataToJson();

    bool getWriteFileStatus() const;
    void setWriteFileStatus(bool newWriteFileStatus);

public:
private:
    bool writeFileStatus = false;
};

#endif  // PARAMDATALOGIC_H
