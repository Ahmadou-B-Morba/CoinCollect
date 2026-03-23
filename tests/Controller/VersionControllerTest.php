<?php

namespace App\Tests\Controller;

use App\Entity\Version;
use App\Repository\VersionRepository;
use Doctrine\ORM\EntityManagerInterface;
use Doctrine\ORM\EntityRepository;
use Symfony\Bundle\FrameworkBundle\KernelBrowser;
use Symfony\Bundle\FrameworkBundle\Test\WebTestCase;

final class VersionControllerTest extends WebTestCase
{
    private KernelBrowser $client;
    private EntityManagerInterface $manager;
    private EntityRepository $versionRepository;
    private string $path = '/version/';

    protected function setUp(): void
    {
        $this->client = static::createClient();
        $this->manager = static::getContainer()->get('doctrine')->getManager();
        $this->versionRepository = $this->manager->getRepository(Version::class);

        foreach ($this->versionRepository->findAll() as $object) {
            $this->manager->remove($object);
        }

        $this->manager->flush();
    }

    public function testIndex(): void
    {
        $this->client->followRedirects();
        $crawler = $this->client->request('GET', $this->path);

        self::assertResponseStatusCodeSame(200);
        self::assertPageTitleContains('Version index');

        // Use the $crawler to perform additional assertions e.g.
        // self::assertSame('Some text on the page', $crawler->filter('.p')->first()->text());
    }

    public function testNew(): void
    {
        $this->client->request('GET', sprintf('%snew', $this->path));

        self::assertResponseStatusCodeSame(200);

        $this->client->submitForm('Save', [
            'version[vers_ed_lim]' => 'Testing',
            'version[vers_descrip]' => 'Testing',
            'version[vers_type]' => 'Testing',
            'version[vers_diam_pc]' => 'Testing',
            'version[vers_met_pc]' => 'Testing',
            'version[vers_tranc_pc]' => 'Testing',
            'version[vers_mass_pc]' => 'Testing',
            'version[piece_id]' => 'Testing',
            'version[pays_id]' => 'Testing',
        ]);

        self::assertResponseRedirects('/version');

        self::assertSame(1, $this->versionRepository->count([]));

        $this->markTestIncomplete('This test was generated');
    }

    public function testShow(): void
    {
        $fixture = new Version();
        $fixture->setVersEdLim('My Title');
        $fixture->setVersDescrip('My Title');
        $fixture->setVersType('My Title');
        $fixture->setVersDiamPc('My Title');
        $fixture->setVersMetPc('My Title');
        $fixture->setVersTrancPc('My Title');
        $fixture->setVersMassPc('My Title');
        $fixture->setPieceId('My Title');
        $fixture->setPaysId('My Title');

        $this->manager->persist($fixture);
        $this->manager->flush();

        $this->client->request('GET', sprintf('%s%s', $this->path, $fixture->getId()));

        self::assertResponseStatusCodeSame(200);
        self::assertPageTitleContains('Version');

        // Use assertions to check that the properties are properly displayed.
        $this->markTestIncomplete('This test was generated');
    }

    public function testEdit(): void
    {
        $fixture = new Version();
        $fixture->setVersEdLim('Value');
        $fixture->setVersDescrip('Value');
        $fixture->setVersType('Value');
        $fixture->setVersDiamPc('Value');
        $fixture->setVersMetPc('Value');
        $fixture->setVersTrancPc('Value');
        $fixture->setVersMassPc('Value');
        $fixture->setPieceId('Value');
        $fixture->setPaysId('Value');

        $this->manager->persist($fixture);
        $this->manager->flush();

        $this->client->request('GET', sprintf('%s%s/edit', $this->path, $fixture->getId()));

        $this->client->submitForm('Update', [
            'version[vers_ed_lim]' => 'Something New',
            'version[vers_descrip]' => 'Something New',
            'version[vers_type]' => 'Something New',
            'version[vers_diam_pc]' => 'Something New',
            'version[vers_met_pc]' => 'Something New',
            'version[vers_tranc_pc]' => 'Something New',
            'version[vers_mass_pc]' => 'Something New',
            'version[piece_id]' => 'Something New',
            'version[pays_id]' => 'Something New',
        ]);

        self::assertResponseRedirects('/version');

        $fixture = $this->versionRepository->findAll();

        self::assertSame('Something New', $fixture[0]->getVersEdLim());
        self::assertSame('Something New', $fixture[0]->getVersDescrip());
        self::assertSame('Something New', $fixture[0]->getVersType());
        self::assertSame('Something New', $fixture[0]->getVersDiamPc());
        self::assertSame('Something New', $fixture[0]->getVersMetPc());
        self::assertSame('Something New', $fixture[0]->getVersTrancPc());
        self::assertSame('Something New', $fixture[0]->getVersMassPc());
        self::assertSame('Something New', $fixture[0]->getPieceId());
        self::assertSame('Something New', $fixture[0]->getPaysId());

        $this->markTestIncomplete('This test was generated');
    }

    public function testRemove(): void
    {
        $fixture = new Version();
        $fixture->setVersEdLim('Value');
        $fixture->setVersDescrip('Value');
        $fixture->setVersType('Value');
        $fixture->setVersDiamPc('Value');
        $fixture->setVersMetPc('Value');
        $fixture->setVersTrancPc('Value');
        $fixture->setVersMassPc('Value');
        $fixture->setPieceId('Value');
        $fixture->setPaysId('Value');

        $this->manager->persist($fixture);
        $this->manager->flush();

        $this->client->request('GET', sprintf('%s%s', $this->path, $fixture->getId()));
        $this->client->submitForm('Delete');

        self::assertResponseRedirects('/version');
        self::assertSame(0, $this->versionRepository->count([]));

        $this->markTestIncomplete('This test was generated');
    }
}
