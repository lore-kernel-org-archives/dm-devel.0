Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384899;
	b=tVp8piDkwTKzJZwoZHa/xmgkvgFUX5zGNJrjOz5BZUv5Jd1GpYlJl4w9akbnTO1BinKB
	 67ZXbKmP9OrGkjC5htmRhw7RNoQBs4VV0v6ZDl4ma/MZXZtojGCVQ3+Xwi0JCaBHXsKxB
	 v2dQdQffGymkJxQsls0ScGeZ32LtPjgaspXKIb5mq88asGRxRrOkXFFAzkIqKp1lT+nCL
	 N8IvH0OyQG5NA0+UJw8jLUeitGZ4rg7K4XbaF4MDdVqFTihyKJp96joN9FxJZN7mYsCGf
	 x0VLUBuBSoC/xpX7skUpdBtHgyunpO0I1bQfz/FPOWgsWyn4J7Otk6WV2Qp2XlHJTPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I993eKDooaC6WwndEQJlfpF0Bf0A0I3G3ycJPynZAAw=;
	b=zN3KZN5NuSbYaeub61vmBsa8Fu5h87Mg949xZQ3EQXYgsyosQhEWZERfPLibePSODEmo
	 NXkjg1+3Xw7WLKzc+jwt2OR3mptlH+2sSAQFQzj6wNCnCxkC01xGVh0Prgc+Z688C4wcC
	 WTmYw2abZS+fJ8wfifuKHtB32tM6SSNFPQFceNQ+gXTscrqlTmUoJp6LgbW4VGbsOhpyR
	 5NWkk1DAcu/fz8hMhn+apelr3OEV26O18pQdEmTJHOA2MXIMFrdEswiuyF3M9q4uM+ZcI
	 F//728NuTOmJU1cJilXRuPUUG/gU3so47cOImkbycGR7YXMseiNbMz/DMO0rJl9gLeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khxeAWys;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4504F606A32C
	for <dm-devel@lists.linux.dev>; Fri,  4 Dec 2026 11:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4504F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khxeAWys
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c523a954b36so130806966b.3
        for <dm-devel@lists.linux.dev>; Fri, 04 Dec 2026 03:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384898; x=1796989698; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I993eKDooaC6WwndEQJlfpF0Bf0A0I3G3ycJPynZAAw=;
        b=khxeAWysq2NTQmPw9rsaKGzqCoZaJVGZckgx+tnJiEQI3VLnnF9PCnluozJ0L3IFq/
         lNMexc3jDvThB1I9/QIlo1MRkLqdjPjaVQbhHzVnUw5xttLqSucVOBxcvuhG2PhsIXoI
         UO5lFE5aj3AY40SlkJji6VDFRgMAoyWe0d3U5f7E2kQ0HzrNLuTI93BXxvotN89B3Q9s
         DchzfR8VcdIavsEQuozqY8zQpSnfVWT1c88/HNxxOlxzMjX7gEcenB3THbhegwLTbtwJ
         Il89XzCfIbEYAkDF+BiZqH5HXSQmUp294s/pR0DdMsNQX0KXZhEfxzhB/bzQXl8AQ9Yg
         +Z7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384898; x=1796989698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I993eKDooaC6WwndEQJlfpF0Bf0A0I3G3ycJPynZAAw=;
        b=pLECJ+8s9FyPAa+7LnTcMcyPqz+z6UDU+4KScGpL3jn4TlG2gAmLxBf7OLdT6Fllyb
         aB/1Aw+RaVP+iePhMqKjABrf76M5RN7Dd3ruztuJmGvg3pXBkOV+XEVzrJL32oy7CC5+
         HU6Riz4j6WhY15LO1N25KrzbK5Z8Mh3zrDsLfEojOlCW9hOonzSbjzs9L9UqkoRFMwdz
         x5PZ8SSXowiP07LNVfkjAarmuyK85Y9fQ40KN4OTsT5+TL0+TNZwMv6vOn7e6IWZHUtB
         tr/p+lBOdszXx94yf4L15uFt4V//TFPQUXoRu5CuQKWquKq4k0vCt3buLBckiBAGLWyO
         Lrbg==
X-Gm-Message-State: APuU4Z+9JjpWI9gyaoa3Fr9zEEfOXlrJ3GUQx0Fp61xllVT3NS0v5K18
	wbPiepWpPfRDCOTVjCXTV+6f82ZRBppQlngjUM76RLZLBCwW4ICJwItUZVBXUA==
X-Gm-Gg: AZFdTZe8YYgj8m2SvG1RLpE/0zqmRi5bvb9GnnvvE78aqWc3Zmqkw195XiUKxcUcojp
	XV7g35e5RIyk4YDWzcKyoNGmva7WEGbbb17PwhVnvYbG7jdL06m07IJZ/tYYRa+Odc5tTcLQcJA
	LUDJTtKmJ8B7IKrH/meAUMKBx0/gMWmb55Zy6+DPAgpPwRFTAjVwB8RK3TvfdzpEF1P1e/lKFKS
	Nifbt1bGDm/w5fhX6Vu8XU49Hmb3TlahMNehv1I4pT3vJCTiq/+fpLHj5BBZAA244CBnvBAMJ58
	Cnek6obTaJYAkGcJdsUaGGPftLJDRadCjzwQTLriuxutAJByiNY73kSCyEQg4nekaCAMwqgrT0t
	hwKNK6Dgdz2v4YyshHnYQs2B/eZqCcrpi4Y/1AIzCP2x7G6LaFEuFFHxCcb44uda8RZqs1we+/g
	Vr6ThLbjSTNMhQW3Oi5uA1GXBU2f4cr7vuR7nqwDWZICN0wgDCEfnMC3oVlSVF6yHits/RpCjIp
	1FEyqDYqtDaHy3/0JVSsTiV1Q52UyqmyuQY5p17Nd8sIn4pb6BJfspytekK12ycDf7FoZTyeE9z
	8zJUjZZ6LNZ9p/L5gg+823+4AhHS4D24CX4bMWYKvJWG6L5ISI3vQtp+TWXYKwoThaSIYopqC8K
	iIA==
X-Received: by 2002:a17:907:80b:b0:c46:645f:cedc with SMTP id a640c23a62f3a-c5262569be4mr114555366b.46.1796384897510;
        Fri, 04 Dec 2026 03:48:17 -0800 (PST)
Received: from localhost.localdomain (87-205-122-125.dynamic.inetia.pl. [87.205.122.125])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380300sm107814066b.23.2026.12.04.03.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:48:17 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: dm-devel@lists.linux.dev
Cc: agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	bmarzins@redhat.com,
	dlemoal@kernel.org,
	shinichiro.kawasaki@wdc.com,
	hare@suse.de,
	hare@kernel.org,
	song@kernel.org,
	yukuai@fygo.io,
	magiclinan@didiglobal.com,
	xiao@kernel.org,
	john.garry@linux.dev,
	abd.masalkhi@gmail.com,
	linux-block@vger.kernel.org,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] dm-table: take the zone size from the zoned devices of a target
Date: Fri,  4 Dec 2026 12:48:08 +0100
Message-ID: <20261204114808.945313-1-illofspeed@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202202631.664896-1-illofspeed@gmail.com>
References: <20261202202631.664896-1-illofspeed@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dm_calculate_queue_limits() stacks the queue limits of all devices of a
target and, for the first target whose stacked limits are zoned, records
the stacked chunk_sectors as the zone size. validate_hardware_zoned()
then requires every zoned device of the table to have that zone size.

A target with DM_TARGET_MIXED_ZONED_MODEL (dm-zoned) can also map a
regular device, and blk_stack_limits() combines chunk_sectors with
gcd(). The chunk_sectors of a regular device is an I/O boundary, not a
zone size. (A zone size is an I/O boundary too, because BIOs are split
at zone boundaries, but the gcd() of the two need not be a zone size.) If
the regular device's chunk_sectors is not zero and not a multiple of the
zone size, the recorded zone size is smaller than the zone size of the
zoned devices, and the check fails on the zoned device itself:

  device-mapper: table: 253:0: zone sectors is not consistent across all zoned devices
  device-mapper: core: Cannot calculate initial queue limits
  device-mapper: ioctl: unable to set up device queue for new table.

dm-zoned's .io_hints sets chunk_sectors back to the zone size and clears
BLK_FEAT_ZONED, so the zone size taken from the final table limits at
the end of dm_calculate_queue_limits() does not replace the wrong value.

Such regular devices have become common. md RAID0 arrays report their
chunk size since commit 4b8beba60d32 ("md/raid0: set chunk_sectors
limit"), md RAID10 arrays since commit 7ef50c4c6a9c ("md/raid10: set
chunk_sectors limit"), and md RAID1 arrays start from
BARRIER_UNIT_SECTOR_SIZE (131072 sectors) before stacking the limits of
their members since commit 86d801e895b8 ("md/raid1: restrict atomic
write limits and handle runtime constraints"). With a host-managed drive
with 256 MiB zones, dm-zoned can no longer use an md RAID1 array, an md
RAID0 array whose chunk size is not a multiple of the zone size, or a
dm-linear mapping on top of one, as its regular device. md RAID5,
dm-stripe and NVMe namespaces that report an I/O boundary set
chunk_sectors as well.

Take the zone size from the first zoned device of the target instead.
Every zoned device of the table must still have that zone size, and
tables whose final limits are zoned (dm-linear, dm-crypt, dm-flakey and
similar targets on zoned devices, where every device must be zoned)
still take the zone size from the final limits, as before. The stacked
limits of a target are only zoned if one of its devices is zoned, so the
iteration always finds one.

Reproducer: a zoned null_blk device (256 MiB zones) as the zoned device
and an md RAID1 of two loop devices as the regular device; "dmzadm
--format" succeeds and "dmzadm --start" fails as above.

Tested on v7.4-rc5 with lockdep, KASAN and DEBUG_ATOMIC_SLEEP: dm-zoned
now starts with md RAID1, md RAID0 (512 KiB chunk) and dm-linear on md
RAID1 as the regular device. Tables whose zoned devices have different
zone sizes are still refused: by the dm-zoned constructor before
dm-table checks them, and for dm-linear by the check against the final
limits, which this patch does not change.

LLM coding assistants (Claude Code, with reviews by OpenAI, Google
Gemini and GitHub Copilot models) were used for the root cause analysis
and for drafts of the code, this changelog and the tests.

Fixes: 2d669ceb69c2 ("dm table: Fix zoned model check and zone sectors check")
Cc: stable@vger.kernel.org # 6.18.x
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Kyrylo Biryuk <illofspeed@gmail.com>
---

Changes since v2 (review by Damien Le Moal):
- Moved the "zoned = true" statement below the new comment in the
  BLK_FEAT_ZONED branch, so the comment is not between two statements.
- Added his Reviewed-by tag. No functional change.

Changes since RFC (review by Damien Le Moal):
- Set zoned = true in the BLK_FEAT_ZONED branch: the if already checks the
  flag (suggested in the review).
- Reworded the I/O-boundary text in the commit message and in the code
  comment: a zone size is also an I/O boundary; the point is that a regular
  device's chunk_sectors is not a zone size, so a gcd() over the devices
  need not be one either.
- Sent as a single patch with no cover letter.
- No functional change: zoned = true is equivalent to the RFC's assignment.

 drivers/md/dm-table.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
index 48f25ab6b..391c68a44 100644
--- a/drivers/md/dm-table.c
+++ b/drivers/md/dm-table.c
@@ -1742,6 +1742,17 @@ static int device_not_matches_zone_sectors(struct dm_target *ti, struct dm_dev *
 	return bdev_zone_sectors(dev->bdev) != *zone_sectors;
 }
 
+static int device_get_zone_sectors(struct dm_target *ti, struct dm_dev *dev,
+				   sector_t start, sector_t len, void *data)
+{
+	unsigned int *zone_sectors = data;
+
+	if (!bdev_is_zoned(dev->bdev))
+		return 0;
+	*zone_sectors = bdev_zone_sectors(dev->bdev);
+	return 1;
+}
+
 /*
  * Check consistency of zoned model and zone sectors across all targets. For
  * zone sectors, if the destination device is a zoned block device, it shall
@@ -1815,8 +1826,17 @@ int dm_calculate_queue_limits(struct dm_table *t,
 			 * After stacking all limits, validate all devices
 			 * in table support this zoned model and zone sectors.
 			 */
-			zoned = (ti_limits.features & BLK_FEAT_ZONED);
-			zone_sectors = ti_limits.chunk_sectors;
+			/*
+			 * Take the zone size from the first zoned device. The
+			 * stacked chunk_sectors can be the gcd() with the
+			 * chunk_sectors of a regular device that a mixed zoned
+			 * model target (dm-zoned) maps. A regular device's
+			 * chunk_sectors is not a zone size, so the stacked
+			 * value need not be one either.
+			 */
+			zoned = true;
+			ti->type->iterate_devices(ti, device_get_zone_sectors,
+						  &zone_sectors);
 		}
 
 		/* Set I/O hints portion of queue limits */

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

