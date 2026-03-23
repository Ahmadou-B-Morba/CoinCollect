<?php

namespace App\Tests\Controller;

use App\Entity\Collections;
use App\Repository\CollectionsRepository;
use Doctrine\ORM\EntityManagerInterface;
use Doctrine\ORM\EntityRepository;
use Symfony\Bundle\FrameworkBundle\KernelBrowser;
use Symfony\Bundle\FrameworkBundle\Test\WebTestCase;

final class CollectionsControllerTest extends WebTestCase
{
    private KernelBrowser $client;
    private EntityManagerInterface $manager;
    private EntityRepository $collectionRepository;
    private string $path = '/collection/';

    protected function setUp(): void
    {
        $this->client = static::createClient();
        $this->manager = static::getContainer()->get('doctrine')->getManager();
        $this->collectionRepository = $this->manager->getRepository(Collections::class);

        foreach ($this->collectionRepository->findAll() as $object) {
            $this->manager->remove($object);
        }

        $this->manager->flush();
    }

    public function testIndex(): void
    {
        $this->client->followRedirects();
        $crawler = $this->client->request('GET', $this->path);

        self::assertResponseStatusCodeSame(200);
        self::assertPageTitleContains('Collection index');

        // Use the $crawler to perform additional assertions e.g.
        // self::assertSame('Some text on the page', $crawler->filter('.p')->first()->text());
    }

    public function testNew(): void
    {
        $this->client->request('GET', sprintf('%snew', $this->path));

        self::assertResponseStatusCodeSame(200);

        $this->client->submitForm('Save', [
            'collection[collection_qtt]' => 'Testing',
            'collection[collect_id]' => 'Testing',
            'collection[vers_id]' => 'Testing',
        ]);

        self::assertResponseRedirects('/collection');

        self::assertSame(1, $this->collectionRepository->count([]));

        $this->markTestIncomplete('This test was generated');
    }

    public function testShow(): void
    {
        $fixture = new Collections();
        $fixture->setCollectionQtt('My Title');
        $fixture->setCollectId('My Title');
        $fixture->setVersId('My Title');

        $this->manager->persist($fixture);
        $this->manager->flush();

        $this->client->request('GET', sprintf('%s%s', $this->path, $fixture->getId()));

        self::assertResponseStatusCodeSame(200);
        self::assertPageTitleContains('Collection');

        // Use assertions to check that the properties are properly displayed.
        $this->markTestIncomplete('This test was generated');
    }

    public function testEdit(): void
    {
        $fixture = new Collections();
        $fixture->setCollectionQtt('Value');
        $fixture->setCollectId('Value');
        $fixture->setVersId('Value');

        $this->manager->persist($fixture);
        $this->manager->flush();

        $this->client->request('GET', sprintf('%s%s/edit', $this->path, $fixture->getId()));

        $this->client->submitForm('Update', [
            'collection[collection_qtt]' => 'Something New',
            'collection[collect_id]' => 'Something New',
            'collection[vers_id]' => 'Something New',
        ]);

        self::assertResponseRedirects('/collection');

        $fixture = $this->collectionRepository->findAll();

        self::assertSame('Something New', $fixture[0]->getCollectionQtt());
        self::assertSame('Something New', $fixture[0]->getCollectId());
        self::assertSame('Something New', $fixture[0]->getVersId());

        $this->markTestIncomplete('This test was generated');
    }

    public function testRemove(): void
    {
        $fixture = new Collections();
        $fixture->setCollectionQtt('Value');
        $fixture->setCollectId('Value');
        $fixture->setVersId('Value');

        $this->manager->persist($fixture);
        $this->manager->flush();

        $this->client->request('GET', sprintf('%s%s', $this->path, $fixture->getId()));
        $this->client->submitForm('Delete');

        self::assertResponseRedirects('/collection');
        self::assertSame(0, $this->collectionRepository->count([]));

        $this->markTestIncomplete('This test was generated');
    }
}
