#ifndef DATAACCESS_H
#define DATAACCESS_H

#include <QList>
#include <QObject>
#include <QSqlDatabase>
#include <QSqlError>
#include <QSqlQuery>
#include <QThread>

class DataAccess : public QObject {
    Q_OBJECT
    Q_PROPERTY(QString tableName READ getTableName WRITE setTableName NOTIFY
                   tableNameChanged)

public:
    explicit DataAccess(QObject *parent = nullptr);

    enum SortType
    {
        Asc,   // 升序
        Desc,  // 降序
        NO,    // 不排序
    };
    Q_ENUM(SortType)

protected:
    bool updateData(QVariantMap values, QString param, QString limit_param);  // 通过特定的参数更新数据

    bool singleInsert(QVariantMap values);  // 只能单行插入数据（单行插入数据快）

    void insertData(QList<QList<QString>>values);  // 不依赖列名的插入，插入时候可能出现问题（确保参数数量正确）

    QSqlQuery queryTable();  // 查询表中的所有的东西(查)

    QSqlQuery queryTableSort(SortType type, QString sort_param);  // 查询表中的所有的东西(查)

    QSqlQuery queryTableFromParam(QString param, QString limit_param);  // 通过参数查询表中的所有的东西

    QSqlQuery queryTableFromParamSort(QString param, QString limit_param, SortType type, QString sort_param);  // 限制参数加排序

    // 查询带参数的限制的数据(用于不确定数据表的查询有判断)
    QSqlQuery queryTableUseParam(QString table, QString param, QString limit_param);

    // 模糊查询(带排序)
    QSqlQuery fuzzyQueryTableFromParam(QString param, QString limit_param, int page, int num, SortType type, QString sort_param);

    // 模糊查询加排序加条件加分页（必须有这些参数不然不通过）
    QSqlQuery fuzzyQueryTableUseParamAndSortAndPage(QString param, QString limit_param, int page, int num, SortType type, QString sort_param, QVariantMap map);

    void deleteTableAllData();  // 删除表中的所有数据

    bool deleteTableFromParam(QString param1, QString param2);  // 删除指定数据

    bool resetAutoIncrement();  // 重置id自增

    int getColumn();  // 获取数据库的列数

    int getRowNum();  // 获取总行数

    QSqlQuery getQuery();  // 只是获取query对象

    // 判断表是否存在
    bool tableExistStatus(QString str);

    // 判断表某个字段是否存在
    bool tableFieldExistStatus(QString field);

    QString getTableName() const;
    void setTableName(const QString &newTableName);

    // 用于如果表不存在则创建表（子类必须实现）
    virtual void createTableStruct() = 0;

signals:
    void tableNameChanged();

private slots:
    void tableNameChangedSlot();

protected:
    bool initialized = false;
    QString tableName;

private:
    QString connectionName;
};

#endif  // DATAACCESS_H
