<?php

namespace App\Tests\Controller;

use App\Entity\Collectionneur;
use App\Repository\CollectionneurRepository;
use Doctrine\ORM\EntityManagerInterface;
use Doctrine\ORM\EntityRepository;
use Symfony\Bundle\FrameworkBundle\KernelBrowser;
use Symfony\Bundle\FrameworkBundle\Test\WebTestCase;

final class CollectionneurControllerTest extends WebTestCase
{
    private KernelBrowser $client;
    private EntityManagerInterface $manager;
    private EntityRepository $collectionneurRepository;
    private string $path = '/collectionneur/';

    protected function setUp(): void
    {
        $this->client = static::createClient();
        $this->manager = static::getContainer()->get('doctrine')->getManager();
        $this->collectionneurRepository = $this->manager->getRepository(Collectionneur::class);

        foreach ($this->collectionneurRepository->findAll() as $object) {
            $this->manager->remove($object);
        }

        $this->manager->flush();
    }

    public function testIndex(): void
    {
        $this->client->followRedirects();
        $crawler = $this->client->request('GET', $this->path);

        self::assertResponseStatusCodeSame(200);
        self::assertPageTitleContains('Collectionneur index');

        // Use the $crawler to perform additional assertions e.g.
        // self::assertSame('Some text on the page', $crawler->filter('.p')->first()->text());
    }

    public function testNew(): void
    {
        $this->client->request('GET', sprintf('%snew', $this->path));

        self::assertResponseStatusCodeSame(200);

        $this->client->submitForm('Save', [
            'collectionneur[collect_nom]' => 'Testing',
            'collectionneur[collect_prenom]' => 'Testing',
        ]);

        self::assertResponseRedirects('/collectionneur');

        self::assertSame(1, $this->collectionneurRepository->count([]));

        $this->markTestIncomplete('This test was generated');
    }

    public function testShow(): void
    {
        $fixture = new Collectionneur();
        $fixture->setCollectNom('My Title');
        $fixture->setCollectPrenom('My Title');

        $this->manager->persist($fixture);
        $this->manager->flush();

        $this->client->request('GET', sprintf('%s%s', $this->path, $fixture->getId()));

        self::assertResponseStatusCodeSame(200);
        self::assertPageTitleContains('Collectionneur');

        // Use assertions to check that the properties are properly displayed.
        $this->markTestIncomplete('This test was generated');
    }

    public function testEdit(): void
    {
        $fixture = new Collectionneur();
        $fixture->setCollectNom('Value');
        $fixture->setCollectPrenom('Value');

        $this->manager->persist($fixture);
        $this->manager->flush();

        $this->client->request('GET', sprintf('%s%s/edit', $this->path, $fixture->getId()));

        $this->client->submitForm('Update', [
            'collectionneur[collect_nom]' => 'Something New',
            'collectionneur[collect_prenom]' => 'Something New',
        ]);

        self::assertResponseRedirects('/collectionneur');

        $fixture = $this->collectionneurRepository->findAll();

        self::assertSame('Something New', $fixture[0]->getCollectNom());
        self::assertSame('Something New', $fixture[0]->getCollectPrenom());

        $this->markTestIncomplete('This test was generated');
    }

    public function testRemove(): void
    {
        $fixture = new Collectionneur();
        $fixture->setCollectNom('Value');
        $fixture->setCollectPrenom('Value');

        $this->manager->persist($fixture);
        $this->manager->flush();

        $this->client->request('GET', sprintf('%s%s', $this->path, $fixture->getId()));
        $this->client->submitForm('Delete');

        self::assertResponseRedirects('/collectionneur');
        self::assertSame(0, $this->collectionneurRepository->count([]));

        $this->markTestIncomplete('This test was generated');
    }
}
