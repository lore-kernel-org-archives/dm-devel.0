Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127043;
	b=Y0Ys/ql1Eu4eQ8w8cgaR6KJ3BdbKe2zxJYrrxsQJSYk6eN697U1wfwomVbQgQnUL/9zP
	 q9CRo9vySds0SwUY/Bc0i2md1SRmuA3PwRHTGiDG/rXgi+j/OGRJNfvS4umfG8JCzlxqm
	 L5SJGeTTCO80K/NaEVdoaebn8HX81D5KuIxbSQWN5puLimjg9tVyl7bQsFjCiRA+NCnpv
	 2T26npjUSoZCbOx3+2c1VI9wMMln33dZgT125bYxUxPWl5zxzIOHL7+iMA1C0XzGWKopf
	 d3BbXuJanMjt1CJig+EWUJnyd7CaiJoqwGgv51fIOgsXTFvpMBTSNjC9IvJq+IddPrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mf8Zt9K+yc7Y8f7jp1oiQtk6zxeuqI3E0EUB8G9SoEU=;
	b=B42/zLtA20znysNk2bWlArHJjJbMcTyJshf0Z1/EE8XfiIhhXixmU6F0Xt2Ke3U2alXs
	 OtQn/rgeKINiqJ/phVQrXgBNr/A2Ua0Qlp1JP7CsOGTov1GAP0tlhyOyjSjwkhOlEW6p+
	 BqYvWyHKq9GtyLqyFW7NlCd0jPMyfA1Z6NS12/ddz3uthHD4N7n0NK5D33AYhUc4dw/wt
	 2RYhrNEg/Cs799v+omGqBnwilZRddoBNJGA6XI/u80Ha+j7pwGx5TgPp7fOq+QS0XKbkP
	 RGGW3Kb9RDXOAsJ0DJ/knAdH1V+8SHldXgmLk3pgjoXiBaowlTN7GwJMbNrTbiQRP0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMw1X4xm;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F11606A339
	for <dm-devel@lists.linux.dev>; Tue,  1 Dec 2026 12:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F11606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMw1X4xm
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c51bf011392so777559766b.3
        for <dm-devel@lists.linux.dev>; Tue, 01 Dec 2026 04:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796127041; x=1796731841; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mf8Zt9K+yc7Y8f7jp1oiQtk6zxeuqI3E0EUB8G9SoEU=;
        b=nMw1X4xm+eDISXREoezhKwvqFGoHcMuEuHA0KzWlaeGpcZdqEpAlTydsuJe7U3Zk3v
         9FBaJEco55GMntDcKxd734feAl5DOHqcc46QOVY28PY6cv4r+CtDnjRIDwGvGn/bhDPV
         f44iSeaSGWmeoCrjFAZMUF8JzCcK+y9HvFmhzX6eBPrC7eq8KZUkwN+MDQTZg5nyMdQz
         dVemjciNBVMOyOwJdLaVDP2OwNtEV3Nuk3JimprVs3YK1wohhWnu4gxvTemuwerU1rR9
         9No8a0HBMd0cu0e0FzYKFkjfEF9yGjB4+eLheJF2kBze+yFB6yIgBnnAbDdwvbEK3Qe6
         2tjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127041; x=1796731841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mf8Zt9K+yc7Y8f7jp1oiQtk6zxeuqI3E0EUB8G9SoEU=;
        b=Ft+aAkBONM7NzHUZ0mKEX8lSrP0wyY42sNKjMl9ukdAvDCcIn4b54rMoQ/Rn3cKce+
         cF9ehg1h4I6OiKz+l9AVC0J+i5o+svpb3ZrHk3g+kTSJbv49khatSYubbdA6P2cwpRop
         QYsZug8MIwQ1K3zZlH3c5OsQ/C9dZQ6djQufV73v/c0GwzNSI9KgBv+NT7yoPYyO3aJ4
         VttOwgLg7Y92xOSJC6hG4eC7dFIgv2CHfh8x7p1EriIF7+j/ukHa/VYq+O9T9sXQPWEI
         /9jzGKFRwBMvhgTCQc9qkUCvxsVJMNXbhm+9bGlWPh+1q4Infb76422xdO2bBv5M4wCy
         0w6Q==
X-Gm-Message-State: APuU4Z/yDvl0K+t9Ri+0lkY9Lvv+lswZJlldz2yxXIBOcNNBac/JMcki
	mtbwcqUZIeluSKgsb5qaJo+LbKLMojqmjlfgkAxUNaVcmFETgE4EegQHCGqikNdB
X-Gm-Gg: AZFdTZfS2znJyjZ+gJt7MWfsoJxBwCGKInd+zajRBVP1UIXo0dFBzV2pkqhH8DpF7JR
	QR2wZ3AlXNLo+6Op7ZvlQKWEOxkPdnU/jygX6w9HPI0LGQ7At4Qq+lpd8cH6iz10gENHAUone4p
	s3cwq6+61Qrs3lb5PjdncGJ3WQvlx60zbaE9sv/wF9WF6MBt3AI0KwZgwKlNSQ4laHd2d7nLTlr
	sSboSBSiBp7H9/PL8qfECK+iwzMZWspsBcMx6ju/WUM7ORea6nIk3jqeFcHoErZGwh4Sfspp8i3
	cNSPjKJPBZgnCr60rIEsWBlCr9dAuFXCgO6bvs9XTHNyENGAbhkTmPASJgCaJ1CgCrWjHuoUVKn
	bbOAe1LRc43Zf+ZFwFuMmJSgYZOP43kuafxYgms2USLPJ9hXp+sVjb5aWYEDXwPKYpC/LW/3wDj
	yoeQcmlERawBu0WEYRzJcZ8tSPXPXhv4b6GaDCF2YB2wSWOKDHCT4l+bt1xMJeIcSyfwhE8t/ho
	39ePJPR1o51qgkd7ISbyVDcQSu0MYvlya61wrm3evSvKE+lcGjhScDmzVAAi71tPAFfXjY8v00h
	c8++Z16eSWcm05L5Xw1QBCx5LvXCoK4kiEWWxVuJnHdRT9Q=
X-Received: by 2002:a17:907:3f05:b0:c41:e0c0:e6b7 with SMTP id a640c23a62f3a-c513a99a69cmr2621105766b.12.1796127041229;
        Tue, 01 Dec 2026 04:10:41 -0800 (PST)
Received: from localhost.localdomain (luna.k.pl. [193.239.59.185])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef9244sm624517166b.28.2026.12.01.04.10.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:10:40 -0800 (PST)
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
Subject: [RFC PATCH 1/1] dm-table: take the zone size from the zoned devices of a target
Date: Tue,  1 Dec 2026 13:10:37 +0100
Message-ID: <20261201121037.366367-2-illofspeed@gmail.com>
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
gcd(). On a regular device chunk_sectors is an I/O boundary, not a zone
size. If it is not zero and not a multiple of the zone size, the
recorded zone size is smaller than the zone size of the zoned devices,
and the check fails on the zoned device itself:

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
and for drafts of the code, this changelog and the tests; the cover
letter has the details.

Fixes: 2d669ceb69c2 ("dm table: Fix zoned model check and zone sectors check")
Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Kyrylo Biryuk <illofspeed@gmail.com>
---
 drivers/md/dm-table.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
index 48f25ab6b..aba085f8f 100644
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
@@ -1816,7 +1827,14 @@ int dm_calculate_queue_limits(struct dm_table *t,
 			 * in table support this zoned model and zone sectors.
 			 */
 			zoned = (ti_limits.features & BLK_FEAT_ZONED);
-			zone_sectors = ti_limits.chunk_sectors;
+			/*
+			 * Take the zone size from the first zoned device: the
+			 * stacked chunk_sectors is the gcd() with the I/O
+			 * boundary of any regular device that a mixed zoned
+			 * model target (dm-zoned) maps.
+			 */
+			ti->type->iterate_devices(ti, device_get_zone_sectors,
+						  &zone_sectors);
 		}
 
 		/* Set I/O hints portion of queue limits */
-- 
2.43.0

