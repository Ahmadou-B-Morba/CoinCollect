<?php

declare(strict_types=1);

namespace DoctrineMigrations;

use Doctrine\DBAL\Schema\Schema;
use Doctrine\Migrations\AbstractMigration;

/**
 * Auto-generated Migration: Please modify to your needs!
 */
final class Version20260323153956 extends AbstractMigration
{
    public function getDescription(): string
    {
        return '';
    }

    public function up(Schema $schema): void
    {
        // this up() migration is auto-generated, please modify it to your needs
        $this->addSql('ALTER TABLE collectionneur ADD email VARCHAR(180) NOT NULL');
        $this->addSql('ALTER TABLE collectionneur ADD roles JSON NOT NULL');
        $this->addSql('ALTER TABLE collectionneur ADD password VARCHAR(255) NOT NULL');
        $this->addSql('ALTER TABLE collectionneur ADD nom VARCHAR(255) DEFAULT NULL');
        $this->addSql('ALTER TABLE collectionneur ADD prenom VARCHAR(255) DEFAULT NULL');
        $this->addSql('ALTER TABLE collectionneur DROP collect_nom');
        $this->addSql('ALTER TABLE collectionneur DROP collect_prenom');
        $this->addSql('CREATE UNIQUE INDEX UNIQ_IDENTIFIER_EMAIL ON collectionneur (email)');
    }

    public function down(Schema $schema): void
    {
        // this down() migration is auto-generated, please modify it to your needs
        $this->addSql('DROP INDEX UNIQ_IDENTIFIER_EMAIL');
        $this->addSql('ALTER TABLE collectionneur ADD collect_prenom VARCHAR(255) NOT NULL');
        $this->addSql('ALTER TABLE collectionneur DROP email');
        $this->addSql('ALTER TABLE collectionneur DROP roles');
        $this->addSql('ALTER TABLE collectionneur DROP nom');
        $this->addSql('ALTER TABLE collectionneur DROP prenom');
        $this->addSql('ALTER TABLE collectionneur RENAME COLUMN password TO collect_nom');
    }
}
