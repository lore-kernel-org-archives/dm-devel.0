Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243195;
	b=ZUqntPE10ctvDwk55SyL9Gx4RQeOrjVjs4L0RHtHbNIVVlN3T7HO2E63wnOhJ4rulIxq
	 npwMdwyFiHys/cZUkWWEpTaQNuqT37CUI/wVhcqx6RZjVMQR+4uj/Rwq357zt5FeSd+7B
	 +O8ePV4OCM1N0+3YZzuF572fZrmY6F0sC2w57GyiYok7OoqCvcLHko6gI3FyIZ8uJn7M5
	 azN3Ay4RijoZBSzPGAAvIqaukSEDEESmZOZxCO0KvChdpCb+t946YVsC6tROUbBhto5hJ
	 4Nj0+y3SJ3x44Xy0Y+RikyUhbRkzxJYEayt5CBvhwLqRIjO4/zzvCT6iNd2MKHA6JJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sz74PkY4z2oGQ9+h75qQXeVEDPXS0zGDT3lIq25t7EU=;
	b=yUbBBsmFLZ7ivXlxp9w84LpDu0jwpRwcozbzgIDHKfNH3FtR2A/aHKDHMP7INdj7XxW3
	 zuIIZDkoQUlu/j8ymex/w4wYvYjeJWaJZX0yKNv8od9g5IdhVDH5etxgMbYS6EQt1OqvI
	 3zcwcZFq8i48YmYV4mMaiL+Zm49kHyRZF3oV31ylNtluJkCEZdq6ZpryFIzFkBXmhbYW4
	 77jcO9dnkNihbnl6HFElviFTbse3W/mPQiGsxTO9wu1nT8HkKxwJcmW0du+9uio19r511
	 TLOYGvz9gi2atDMN2LGv0j0nnwLclgwTrMWu7liEg6BZtntfAJBks57iksbn2s6J24A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aoKYl7BC;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BED9606A333
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 20:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BED9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aoKYl7BC
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c515369b627so1550926466b.1
        for <dm-devel@lists.linux.dev>; Wed, 02 Dec 2026 12:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243193; x=1796847993; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sz74PkY4z2oGQ9+h75qQXeVEDPXS0zGDT3lIq25t7EU=;
        b=aoKYl7BCsLptJWR1QnEh+tt9YYpcuHnV2cSm/lVD/b+SikqYoez5SZ1A9y0z9Vtj6f
         wNHg2qDYT9A+Q2unVG3qlr62I7xFCynOL7OZqp6bKey6yJSdgbopuCRsPL914YOoinHk
         HYoUAWGkYans0V8cMKdVqzt3kmB6puUZ4S4dPT7/sMBCSdYPjNf7fG9PqQCbQcnSLPQQ
         9H+xL3GzWZO5sCRQiUWhXCSkylp4XydmwrfAUf4LEVMgZLsPQrfBAMibUehL7qLyq1iX
         3/eN9kVCszYEwrKITUgpEtsAg5J33jNXvYAPAJEsMjIsvw46DXEXWAjFyMybC0oMH/kW
         60/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243193; x=1796847993;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sz74PkY4z2oGQ9+h75qQXeVEDPXS0zGDT3lIq25t7EU=;
        b=zwCs9jNYWRCGe1z6TUIdfB5UcjiXX3LWRiZhczShO0cqt8mfSncduj76DvfRO5zPiD
         k0tEbl/fej0LqS1EF92xj32qXrQee3ySB5Vq+TohIdCpkSQTmzLQN9xzIxPAohPEJnP3
         atPl3pmRD+Pfn1Qrnxa1Ne9QL8bupT0O2oD2oL5XBPIxpHi5YGri+62Gv7bdpvrxzFfw
         KkVvqaXTGI5vUgYjLPnHnfgmsGkdLyTtW3wYPrC8ddGalHwjcE4SP9UHnPMx//IJU5Z9
         fpRm+bI9oy647Slmb1ZuUf5WMtgcAFPmBRfrFrEGoG6J6bsKjKV0PvX4GoRSSy9P7+H+
         n31g==
X-Gm-Message-State: APuU4Z/TnLX48w5zV0sV7FFG2n6MuZ0CNUPvmLNRwwD9k7i+GYNhssQ6
	BMHMZvpPnJY1cWE/vP9nuWahjcTu2Bpaayy2A+z2NwUqSHx024w7eO9QSImNTA==
X-Gm-Gg: AZFdTZdKPuzjdWgPu7V2RD4ZiO2RcHuYqhYKYehjjFXW/2j8WH699O0iHUWQDuUtMmV
	Mj7VTcW9Kh+hVnbW3Zgy14ozC9RDdGkhqoqfj5CvaW3smUxfMsHCoec0sWKujpwv8rGSoZefIYE
	MiIA6n+GGobaLvMMRZkqklIhZHZvELZJ9jpiR/jbYgiOS4sOxiGIE7KjbQbHTrxEhiOLTPPb4DK
	yIJzaYKjnPUQUfo1zkXz2gl8MPMyKDzDDwEccN+EGav/6F9TlfyBoOae4Hk3XwUIS3sLstqEgt/
	3R5gUik+THOGJpMP6KGeRgmVh4Z4h57XUaVi6eYbCRn6F5tD7R8SW5U4Lu6pahc5w7CmgLfX7yu
	70t22XNvmqvecYFp0tiSIU1Mmh43BJPoreEbFhf/WyhuE4Vah3ETUaOcUbEQ/SVtsC+eS8GaGSX
	oxKxaLmFGKX/GPYrXkrENoraBfBNm4R//S3bGBEz94UNA+1/bRV5JoJJ39UZk71DmYLQkM2n+Xo
	pnm0fZ+/xCcAQZ/kPIzTLV6Docpu7KX/4jKjYbKcBqM5tZDWGu8FPZ51Hjfybnko8trKjkz7lxO
	vfrYMFUNTgQgP4Dq27MG2xQy0Aw93rM0lBqBhQwOXA5rUFrMZmiRVXM9pEWHkbSSNxEN8KSXfLB
	Pgw==
X-Received: by 2002:a17:906:68db:b0:c50:475d:980e with SMTP id a640c23a62f3a-c513ac9c694mr2403395866b.38.1796243193295;
        Wed, 02 Dec 2026 12:26:33 -0800 (PST)
Received: from localhost.localdomain (87-205-122-125.dynamic.inetia.pl. [87.205.122.125])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b002b9fsm1356164766b.78.2026.12.02.12.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:26:32 -0800 (PST)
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
Subject: [PATCH v2] dm-table: take the zone size from the zoned devices of a target
Date: Wed,  2 Dec 2026 21:26:31 +0100
Message-ID: <20261202202631.664896-1-illofspeed@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201121037.366367-1-illofspeed@gmail.com>
References: <20261201121037.366367-1-illofspeed@gmail.com>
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
Signed-off-by: Kyrylo Biryuk <illofspeed@gmail.com>
---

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
index 48f25ab6b..4c39c97f3 100644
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
+			zoned = true;
+			/*
+			 * Take the zone size from the first zoned device. The
+			 * stacked chunk_sectors can be the gcd() with the
+			 * chunk_sectors of a regular device that a mixed zoned
+			 * model target (dm-zoned) maps. A regular device's
+			 * chunk_sectors is not a zone size, so the stacked
+			 * value need not be one either.
+			 */
+			ti->type->iterate_devices(ti, device_get_zone_sectors,
+						  &zone_sectors);
 		}
 
 		/* Set I/O hints portion of queue limits */

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

