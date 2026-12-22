Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797914423;
	b=uBJn0OsVFBRUW4GvcLNY2jQdJGUvG4OeOYTPMbsnfo1YNALUKkK2KutvaqyMXH6sCTe6
	 Zv/tLYnNxsgo+iGrbHjL+Qg0n7G76W5fGLTwak4aIjTE6+EP8W8/rNn9JssVhd/YWPrPc
	 4vGVi9f6xMRbO7jabshTaxklSGC39IQmXen9oMAskf32HA3ETTh/nD82BL9nw7HxfOSMG
	 MRz5ei2FjWXDsZBQVolyguGgUrZFUUDsf09Pkt6SUgLepjARJlQMFkCO9E8jdsWyRTA/G
	 9iw7sYKHgv3IEtKZPk5+qBEI5k8v3lpBMWGXMkOdwH0sZZajqD+7gOVzGBS1JYP9nOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=G2DO52tiAuhtYlreFz0qu+heRpttmMLZU3V+Xe65uV4=;
	b=MruzFYAQm4SevAiCKKQy3oIfOTwIIKgte4T5oMA8kQGATQXhGIH/ehne0iQPeePK9fd4
	 dOlWBgLnSVyElH4EnNiu5f6PL+6x8g1g3/BKeGcW0RZ6g5ai/JyuF2tGdgn+5eF6LP1wM
	 8whwN5lWobg+Bh6QNAVdW33n7fe6QKD7TqqR+8Hoy1t0RfJ+atMT63oIT9aPoQ2Ka1rds
	 N+mnj8c3Yc1jUcYTmm/EZZKvnOItCOv60wluw/uUCo3LfclCvve3J/vXP5zmwxzx3BJ2e
	 APvnRb3j8JdY6w8E9CdGhCHaNtZKRbw0WcEX9Gd3QMvckG9l8BymPH4wdeUPIA1WHjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7CdBwGy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931FA606A31A
	for <dm-devel@lists.linux.dev>; Tue, 22 Dec 2026 04:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 931FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7CdBwGy
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b8f92dbd76so1611107b3.0
        for <dm-devel@lists.linux.dev>; Mon, 21 Dec 2026 20:40:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797914421; cv=none;
        d=google.com; s=arc-20260327;
        b=sl3S6zdZWXfHh9MPF+tc+7RQfPEOi3CnrHa2esEv7UEnmb5gkA7Qy1nwLfEcZFoWqK
         f/OSUijxN4FZiutz7RkawPb7a0q1JAAnjdCbYYMWbfSj24MLRCFbCoVEkmo2RqxyIXcm
         Xh65N/DyeuPlchIFIBYXwYqGW0hLV60k2zddy/+4R2+bHXHwscaEuFN6YOKvhabzzhK8
         4XgsIUioYuoZEGrjJpM4K6L4T1nWaGcsO8XyJNBuGJJMcXm1fWBluXbsRdb42f7hVr3s
         LR8cBPYYpEawOJqUGNpvndvcTGsAYfgQVWpHUvnEg+t25aSPMcf6VwZpimwHDHbaZTer
         WAdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=G2DO52tiAuhtYlreFz0qu+heRpttmMLZU3V+Xe65uV4=;
        fh=/qjq27jLZAUz/ked6zyyY2IO5dj/38OBVnvIjdV2aBI=;
        b=gGXKmQ17q2u2SXrH6GMGc/M8ddEyvd23+SDC3xrA3QvJDGVr5pcZpWfowfd9iZUOzH
         hi2l324CaBknP+2Vmch9eFuPnQKdXXu+ejS6dCW6rHlCcHu5gBfJJB7q4UIP726sks9L
         lXjlAv2gZpsBHMpapByeiU+pycEAIUF8Q4g0CRSU+eWB0gg7A4KYZh1nDsBOhBrp5RHx
         AhJNMVTt6zL6fWhJzBiLqBD/mqHk7OaYqLKq6Q1AxXACLPFlkx1cHgh62H/p41I7C4mb
         Zzdnx9dgTWkoBtnY5zuwjyrxSTtnoJ1ABn5N3cVqFXNswdPr86Mu05A2C728glkyAF9l
         3RGw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797914421; x=1798519221; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G2DO52tiAuhtYlreFz0qu+heRpttmMLZU3V+Xe65uV4=;
        b=H7CdBwGyP+EuBpLMXgf0LdMrEn/xOnuZuJLFPRrQb9+T4TVVNQSiruTciQPawggXWc
         leYii0I9JW8LvviHkYZxerqBgvPf+bjUnOvbkkEBkuJ7duJwGygL2489G37XdCeeHEcx
         RrCLPUZECQUQQDyH3UtekA0+6xl1pVh76TTVjckaNY2yotQ0os0ACrUVoUYK4TpOeWvj
         06PQk98QKKM231yceljNusDGY0MXx0PXezsGMqLU3xT+r4qEL4LldLe55iaeLkws+F4e
         8smuvI/l6bm3zXKfGp+DBeuJPDPTCf1u8rdSsbpIuqOo9B52NLh1m9pRhSFnvXbgXs4Z
         XBCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914421; x=1798519221;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G2DO52tiAuhtYlreFz0qu+heRpttmMLZU3V+Xe65uV4=;
        b=tjyG6sxJ76BCo7BWCpC2oQtNZKsz35PVYI+6ZuHPNDGbJ4imIUdgCpRyNHwjgxz4uf
         s/XEDfr7GlOiIu7ZDtvV092x4MxbcH7al4UUHn7Orc3rkTZ24Ngu+Z4WeOccEYo0i+9M
         iQTqzYz19nOf6nMrsjrtLwMkzO0L7Lrgp4mMDqIus1Kq3dCC6+8Ap/e/W+KeHG85j3id
         5voXnZf2kNZLndQAzaiopdT85kfiNIbiKuKhVEPEseY9FssuHnVnTUqo5bSlDUmmtBNU
         ouElBdJ0oGTswsxdhoDHix4YdSaPey8HeiKpy1FThmWzzCtVg31WlGxTux2pSVOb0SzR
         HzjQ==
X-Gm-Message-State: AB4q+uFZQ9Mm+icjCo+zpprxJaQX3aZuQiSB/t0BbhT57EBB8NoF3UIV
	AxAr3LnNct3TgwdCfawVyvlwjoMTOlDjdJhGq4pc5lqtpCLcLvbRuwSjKJ5TGELHaXAia1cT4hx
	Q81pWHA4kkn3rPaTY7ZNYaGZTTyQ86ak=
X-Gm-Gg: AZFdTZeYkq9vNn1cgOqMarpBEkYLgHT0qtDdLO25v9IS+Rj4gBHw/uNipfvlCl/YG9t
	tORGnvZjm5ENtnluVnoCOB3lXUy3GG859VVkafTW1k9ClnaU+1S70qGinTByPEvW9hnSlk0b6/I
	wLZSLNIPFJHy9C/XRdMY3JH6t0zsnGKHlcAzepjO0l3jtlbcKvyjWagk6Z9OdRoZBYdc68nHHxA
	d773kJ9Sfb4VQwa1fGmvLaEf1b1vPe9ZeQfB8jbEiOP0/ezQ6dsDQxcMOHZj34yyKrWfqAwsV6r
	yaIcqiIIjmJPbJQPvmO3QQMCX+JMp9bZqAHXWaO2MwMOu5djiOuP2U7f6+RAr69b1WctMj5Gl3Z
	gxSv1V/S/TNR14qx2Sn/+/3kp+0D6uUyMMhX6+M+c8YaWXLVtWaXQfdsALCM=
X-Received: by 2002:a05:690c:c513:b0:8b4:d621:8849 with SMTP id
 00721157ae682-8b919217db7mr3326707b3.15.1797914421650; Mon, 21 Dec 2026
 20:40:21 -0800 (PST)
Received: from 501727144966 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 20:40:21 -0800
From: Denghualuo <249707737z@gmail.com>
In-Reply-To: <2026122125-playlist-hacksaw-dc09@gregkh>
References: <CAFme0OQa+t4z6GwaKbtg1x+xT3uFY20RH567K_axTS83px3Ygg@mail.gmail.com>
 <2026122125-playlist-hacksaw-dc09@gregkh>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:40:21 -0800
X-Gm-Features: Aa3M54qiLUlHTBgW9SotUECnSKTNZ1R0qOwuOnSD4nQKn9Ip0pUbHrQg1YKKAEk
Message-ID: <CAFme0OQhEYfFfgpKp0vWqSe=x=VkNu1=a27i48+k_T=Snxw=yA@mail.gmail.com>
Subject: Re: dm-mpath: slab-out-of-bounds write in multipath_init_per_bio_data()
To: Greg KH <gregkh@linuxfoundation.org>
Cc: dm-devel@lists.linux.dev, Alasdair Kergon <agk@redhat.com>, 
	Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>, security@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

Sorry about that. Resending with the fix below and the DM maintainers and
dm-devel Cc'd.

I tested the fix: 6.12.121 built with the patch (same KASAN config),
reproducer run 3x: no KASAN. Unpatched 6.12.121 crashes 6/6.

From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
From: Denghualuo <249707737z@gmail.com>
Date: Tue, 22 Dec 2026 04:40:00 +0000
Subject: [PATCH] dm mpath: always use multipath_per_bio_data_size()

multipath_init_per_bio_data() unconditionally uses the full
per-bio-data size:

	return dm_per_bio_data(bio, multipath_per_bio_data_size());

i.e. sizeof(struct dm_mpath_io) + sizeof(struct dm_bio_details)
(24 + 64 = 88 bytes), and then calls dm_bio_record() on the
struct dm_bio_details that follows struct dm_mpath_io.

multipath_ctr() however only sets ti->per_io_data_size to that value
when m->queue_mode == DM_TYPE_BIO_BASED; otherwise it sets
ti->per_io_data_size = sizeof(struct dm_mpath_io) (24).

The two can disagree because dm_table_determine_type() inherits the live
table's type when the new table has no data devices, and multipath is a
hybrid target (it provides both .map and .clone_and_map_rq). A multipath
table with zero priority groups loaded on a device whose live table is
bio-based gets t->type = DM_TYPE_BIO_BASED from the inheritance while
m->queue_mode is still DM_TYPE_REQUEST_BASED. per_io_data_size stays 24,
but multipath_init_per_bio_data() writes 88 bytes into the bio's
per-bio-data (bioset bio-264) -> 64-byte slab-out-of-bounds write:

  BUG: KASAN: slab-out-of-bounds in multipath_map_bio+0x43f/0x450
  Write of size 8 ...
  The buggy address is located 64 bytes to the right of
   allocated 264-byte region

Fix this by always setting ti->per_io_data_size to
multipath_per_bio_data_size().

Fixes: e83068a5faaf ("dm mpath: add optional \"queue_mode\" feature")
Reported-by: Denghualuo <249707737z@gmail.com>
Signed-off-by: Denghualuo <249707737z@gmail.com>
---
 drivers/md/dm-mpath.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/md/dm-mpath.c b/drivers/md/dm-mpath.c
index 3b3aa9d09253..cf8a1f550fb3 100644
--- a/drivers/md/dm-mpath.c
+++ b/drivers/md/dm-mpath.c
@@ -1264,10 +1264,10 @@ static int multipath_ctr(struct dm_target *ti,
unsigned int argc, char **argv)
 	ti->num_flush_bios = 1;
 	ti->num_discard_bios = 1;
 	ti->num_write_zeroes_bios = 1;
-	if (m->queue_mode == DM_TYPE_BIO_BASED)
-		ti->per_io_data_size = multipath_per_bio_data_size();
-	else
-		ti->per_io_data_size = sizeof(struct dm_mpath_io);
+	/*
+	 * multipath_init_per_bio_data() always uses
+	 * multipath_per_bio_data_size() bytes, independent of the queue mode.
+	 */
+	ti->per_io_data_size = multipath_per_bio_data_size();

 	return 0;

-- 
2.43.0


Reproducer (root, needs CAP_SYS_ADMIN; the dm ioctl path requires it):

  1. DM_DEV_CREATE
  2. DM_TABLE_LOAD "zero" target, resume  -> live table type = BIO_BASED
  3. DM_TABLE_LOAD "multipath" with args "0 0 0 0" (features=0,
     hw_handler=0, nr_priority_groups=0, next_pg=0) -> no data devices,
     so dm_table_determine_type() inherits BIO_BASED from the live table,
     while m->queue_mode stays DM_TYPE_REQUEST_BASED
  4. resume, then pwrite() to the dm device -> multipath_map_bio() ->
     multipath_init_per_bio_data() -> dm_bio_record() writes 64 bytes
     past the end of the 24-byte per-bio-data.

Full PoC (my first mail had the 154-line C source; can resend if you
want it, or it is small enough to paste again here).

Thanks,
Denghualuo
