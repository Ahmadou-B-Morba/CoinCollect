<?php

namespace App\Tests\Controller;

use App\Entity\VersionEmiss;
use App\Repository\VersionEmissRepository;
use Doctrine\ORM\EntityManagerInterface;
use Doctrine\ORM\EntityRepository;
use Symfony\Bundle\FrameworkBundle\KernelBrowser;
use Symfony\Bundle\FrameworkBundle\Test\WebTestCase;

final class VersionEmissControllerTest extends WebTestCase
{
    private KernelBrowser $client;
    private EntityManagerInterface $manager;
    private EntityRepository $versionEmissRepository;
    private string $path = '/versionemiss/';

    protected function setUp(): void
    {
        $this->client = static::createClient();
        $this->manager = static::getContainer()->get('doctrine')->getManager();
        $this->versionEmissRepository = $this->manager->getRepository(VersionEmiss::class);

        foreach ($this->versionEmissRepository->findAll() as $object) {
            $this->manager->remove($object);
        }

        $this->manager->flush();
    }

    public function testIndex(): void
    {
        $this->client->followRedirects();
        $crawler = $this->client->request('GET', $this->path);

        self::assertResponseStatusCodeSame(200);
        self::assertPageTitleContains('VersionEmiss index');

        // Use the $crawler to perform additional assertions e.g.
        // self::assertSame('Some text on the page', $crawler->filter('.p')->first()->text());
    }

    public function testNew(): void
    {
        $this->client->request('GET', sprintf('%snew', $this->path));

        self::assertResponseStatusCodeSame(200);

        $this->client->submitForm('Save', [
            'version_emiss[vers_id]' => 'Testing',
            'version_emiss[emiss_id]' => 'Testing',
        ]);

        self::assertResponseRedirects('/versionemiss');

        self::assertSame(1, $this->versionEmissRepository->count([]));

        $this->markTestIncomplete('This test was generated');
    }

    public function testShow(): void
    {
        $fixture = new VersionEmiss();
        $fixture->setVersId('My Title');
        $fixture->setEmissId('My Title');

        $this->manager->persist($fixture);
        $this->manager->flush();

        $this->client->request('GET', sprintf('%s%s', $this->path, $fixture->getId()));

        self::assertResponseStatusCodeSame(200);
        self::assertPageTitleContains('VersionEmiss');

        // Use assertions to check that the properties are properly displayed.
        $this->markTestIncomplete('This test was generated');
    }

    public function testEdit(): void
    {
        $fixture = new VersionEmiss();
        $fixture->setVersId('Value');
        $fixture->setEmissId('Value');

        $this->manager->persist($fixture);
        $this->manager->flush();

        $this->client->request('GET', sprintf('%s%s/edit', $this->path, $fixture->getId()));

        $this->client->submitForm('Update', [
            'version_emiss[vers_id]' => 'Something New',
            'version_emiss[emiss_id]' => 'Something New',
        ]);

        self::assertResponseRedirects('/versionemiss');

        $fixture = $this->versionEmissRepository->findAll();

        self::assertSame('Something New', $fixture[0]->getVersId());
        self::assertSame('Something New', $fixture[0]->getEmissId());

        $this->markTestIncomplete('This test was generated');
    }

    public function testRemove(): void
    {
        $fixture = new VersionEmiss();
        $fixture->setVersId('Value');
        $fixture->setEmissId('Value');

        $this->manager->persist($fixture);
        $this->manager->flush();

        $this->client->request('GET', sprintf('%s%s', $this->path, $fixture->getId()));
        $this->client->submitForm('Delete');

        self::assertResponseRedirects('/versionemiss');
        self::assertSame(0, $this->versionEmissRepository->count([]));

        $this->markTestIncomplete('This test was generated');
    }
}
