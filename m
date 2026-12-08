Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733279;
	b=E2TtMBV0RWnMm9OxgUfuR9Yd75rY0jg4vQfGGKlM8y1s4U4ZoaLsKOiJWNSD+JZ4jflM
	 Gh/RMx/HwMEQmz2CFQuBaKhelXfQlmagVe1E/OEn6OuV2be0mFDgNnDTy8LSOFVe46dTI
	 u9yzYW8r/uFPEYYTq0rkK08wyOTbMCOv17rHoANmrZeAKvYrYuEhBYFcz0GyiY+6VO2P7
	 bCOWRienDfzCzpvRutpszkxDx7tnAmr7PE13OGm88mKkDTO5drQcKdx6C3kg3OqV2kdNe
	 blOJhCKb6NqU5LFhgqcfvF6O56eoEbqmpE+jZ8k0qaipw9ljta8YBKZZU9rb65zoIeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733279;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=bW2IL8wf4kOc3xVLKM2wwoa9RM9nilzPhpNZMNYy9SM=;
	b=htyVzh0wtNCJ1io7pNVZi+5ZuEMcpAoqbf08ExG1dhnuZ4Y/ZTM/Wt3cTys7EcdBNu7S
	 lxpUURN9fYGk8/klf+Nskr1Dwsnx8jvFPJdZsnH2ZOBrnQJePexBJ+av6U85Tf1BQW6VE
	 GHOGqeHR3oRvOpqWOiIr1QaOk3LFGv9UP4vp39Oq82wVFj8DA3befA9HXCZj1CglyHQy/
	 ksFISN0Jk4bKECyqlPdyCCo64SWBwxZn0KtmW/q1G4C0cX7GuJfHoVfvIIN2F7zafNV7g
	 C7c6NECk3ufWhYHDZobAkIE2ctLwWNQLEIxXCl/HjTDYIyWUOlHtlcQTUXIajNviuVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=bzMVPrUK;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A92606A33C;
	Tue,  8 Dec 2026 12:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A92606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=bzMVPrUK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=Message-Id:Content-Type:MIME-Version:Subject:Date
	:From; bh=bW2IL8wf4kOc3xVLKM2wwoa9RM9nilzPhpNZMNYy9SM=; b=bzMVPrUKiE5mmSEcSpw
	PyzI7MFgSkLEQRkTM2Mfw3a/m7xbtYXFlil5fsgb9BT7LFFXMxFRU1a8gWaheKGTDaAulyj7AE1nm
	eEQLaVLV2n3B2ZQnopcVMUPi+jgtVh5LObAA4xeUmcK/PZ918KM+FXw1gIz2EgZLavso3s8Hm3PuL
	rN1i+Yly7NSS3leHD6sR/KcQJdu+NxPeAQ1sBySiveaeuCMdeX1uqoD4O1PtXjm5dF7nZrJPV6NAa
	+msHBOr2cIYdrls3V8T6C+mbBwzdOfxwwMn+IKCPvu7gDjbyBxgATYx2FE+dYPzOwvFTDLVPChOzq
	dNo3Q1LbUfVwd4Q==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=[127.0.1.1])
	by relay.virtuozzo.com with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.ivanov@virtuozzo.com>)
	id 1xauOM-002F85-2x;
	Tue, 08 Dec 2026 13:34:20 +0100
From: Alexander Ivanov <alexander.ivanov@virtuozzo.com>
Date: Tue, 08 Dec 2026 13:34:28 +0100
Subject: [PATCH] block: fix segment count of a gapped discard on a
 single-range queue
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-discard-gap-segments-v1-1-042ab4a0e874@virtuozzo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDtgYq21VxEX+RnTKRglo1IQ7
 95Yl9/ivR2EEpPAq9gh0cbCU8xQtwLc28RAyD4bdKkfSpcNehZnksdgZhQKI8VF8OnvtbKtaex
 QQU7nRAN//9uuvyyr/ZBbzhccxw9c0ampeAAAAA==
X-Change-ID: 20261207-discard-gap-segments-8d451b9a7bf3
To: Jens Axboe <axboe@kernel.dk>
Cc: Christoph Hellwig <hch@lst.de>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>, linux-block@vger.kernel.org, 
 dm-devel@lists.linux.dev, Alexander Ivanov <alexander.ivanov@virtuozzo.com>
X-Mailer: b4 0.16.0

blk_recalc_rq_segments() returns 1 for a discard or secure erase request
whenever the queue takes a single discard range. That is right for a
request merged on such a queue: there discard bios merge only when they
are contiguous.

A request-based dm device, such as dm-multipath, can move a request to
a queue with other limits. It inherits max_discard_segments from its
origin, so on nvme or virtio-blk discard bios with gaps merge into one
request.

A table reload installs new limits without freezing the queue, and the
request queued while the device was suspended is cloned onto the new
origin after resume. If that origin takes one range,
blk_insert_cloned_request() counts one segment and accepts the clone.

The origin then discards [blk_rq_pos(), blk_rq_pos() + blk_rq_sectors()):
blocks nobody asked to discard are lost, and the requested blocks past
blk_rq_pos() + blk_rq_sectors() are kept.

Count a new segment for every bio that does not start where the previous
one ended. A request that is not one contiguous range is then rejected by
blk_insert_cloned_request() with "over max segments limit" instead of
hitting the wrong blocks.

The rejection is BLK_STS_IOERR, which dm-multipath takes for a path
error, as it already does for a clone over max_sectors: it fails the path
and retries the request on the next one, which rejects it too. With
queue_if_no_path the request is retried every time the paths are
reinstated; without it, the discard fails with EIO, along with any other
I/O issued while no path is valid.

Fixes: 1e739730c5b9 ("block: optionally merge discontiguous discard bios into a single request")
Signed-off-by: Alexander Ivanov <alexander.ivanov@virtuozzo.com>
---
Reproduced on v7.4-rc6 in a VM: dm-multipath over an nvme-loop
namespace (max_discard_segments 256), mq-deadline on the dm device.
While the device is suspended, 16 io_uring discards of 64K at a 128K
stride merge into one request. The table is then reloaded onto a path
over loop (max_discard_segments 1) and the device is resumed.

Without the patch all 16 discards succeed, and loop discards [0, 1M):
the data in the gaps is lost, and the extents past 1M are kept. With
the patch the clone is rejected with "over max segments limit.
(16 > 1)" and the discards fail with EIO. Adjacent discards in the same
setup still merge into one request and reach loop.

I can post the reproducer if it helps.
---
 block/blk-merge.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/block/blk-merge.c b/block/blk-merge.c
index 501ddc01c449..6d21091ee9a7 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -548,15 +548,19 @@ unsigned int blk_recalc_rq_segments(struct request *rq)
 
 	switch (bio_op(rq->bio)) {
 	case REQ_OP_DISCARD:
-	case REQ_OP_SECURE_ERASE:
-		if (queue_max_discard_segments(rq->q) > 1) {
-			struct bio *bio = rq->bio;
-
-			for_each_bio(bio)
+	case REQ_OP_SECURE_ERASE: {
+		bool multi = queue_max_discard_segments(rq->q) > 1;
+		struct bio *bio = rq->bio;
+		sector_t end = bio_end_sector(bio);
+
+		nr_phys_segs = 1;
+		for (bio = bio->bi_next; bio; bio = bio->bi_next) {
+			if (multi || bio->bi_iter.bi_sector != end)
 				nr_phys_segs++;
-			return nr_phys_segs;
+			end = bio_end_sector(bio);
 		}
-		return 1;
+		return nr_phys_segs;
+	}
 	case REQ_OP_WRITE_ZEROES:
 		return 0;
 	default:

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-discard-gap-segments-8d451b9a7bf3

Best regards,
--  
Alexander Ivanov <alexander.ivanov@virtuozzo.com>

