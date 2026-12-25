Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220827;
	b=pxD5AUgC9W1B6vW/vzJzYmQzpS+6C5cFou4UukBugOFwv5m9G4UvFFwmXoPIhT9uJ/88
	 3IjnIOaytTGduPqpF5uW6fxNUcxGPoIkWQ0l3WoZjrvRInkYQv9DvGXhZ8JvdwuXBtdhc
	 C3JezS82W0T3HQmZ8eQyEX9k9lHJpmB7Iv0GKeEw1VwHJFmqMoNlA/QruHtOmGSgq1/OP
	 a461/GLnp+DJTtKr0LkpzwhWsXoUdwl8CPXnB5fbFmV4vsXxVD9OfO/QhKSzG+Saq3otv
	 eD+kJhPzLLyQHpw1CQKzGf/fys8slxXjBwQ57V49IkbjsDsm5xbD5M1CwsxEi2SE54Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WVaT+n3Enhezphg1XFHTD60tjOOyhEJAH41BnEP1wPc=;
	b=MgRqlRJDVyUs3nJSAdPOGF28a5xITMBabcXxyrI/GY8M235hU1fNvWCZY2YOyjIoft9/
	 tQ/H2xpL1ioW2L6keOBDpdlbly8LxwP/1h3RAR64eajcy8LMjhA+w97Gm4323ryA1tT5I
	 Z0CNpth2u27wLtQA16L7hkZcgjQ+9IzSa7j7U/yBc7vkLzFSdpqOb3fgfWaH28zt5Silz
	 hm4az4kHbey7T0p9rpWyCWiPIsWCYkd+w4s1CpIF3I3+M5QeYVz62StF7j7OlPUBKX1d1
	 Ub3EmNBE84qinxMo4z38+xvAxiAzOb3kmQM69zmrR7vynqHExLk/hkScrxfXGUgzKTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="mmI5s0j/";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF9C606A322
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 17:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF9C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=mmI5s0j/
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso1963681f8f.3
        for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 09:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220825; x=1798825625; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVaT+n3Enhezphg1XFHTD60tjOOyhEJAH41BnEP1wPc=;
        b=mmI5s0j/sgGzFgcDZ3KfabqNaj6bnBIYHCvMzfaLJLKfibFzkWiDVHkmE0HkhJHlpt
         80P0C+1/C22skBbNnftll/OILH438KRNt3NKFbb4idpm5FP3ES5kjIqwplYaRKEyfFSf
         FMTRNFrjuxAJYXPPwxa1zimaQ+uXx+hNmXqRLr5rJzYNSNeUzQfhKGPHZ5inXWig67Cv
         Jki88tnM5TAh5lckn9a+VmWgd39Gq85CfGZ8xAaWO6iDEM7tEtGKXEGAKPZeJ6/TTq0s
         cN11aQD/+eYjuP/NgrYc1DtpBl8d+LZKGMEnNaJPHFA41UXWFk87VHJksSrI4uqERBgW
         SeCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220825; x=1798825625;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WVaT+n3Enhezphg1XFHTD60tjOOyhEJAH41BnEP1wPc=;
        b=0bZoMdVf73aI30JCLFSmsuBJLtY7UmQLi4lOR8E5rJ7eewk2gxugCaQ66+naoYUbHb
         dZ/7MECDGwOBTqOF7yOi91VR4bqk60FzkV6oW/NIP47yd0BXgVvuPhAfnt9Vnrk+Mh7u
         ahhtJOvDYNu3FndgfNX5Z96tExZVVh15NHRAUxE5GXRktvSUK4amyZv9Mi8S6c7wbS6k
         /aKR45XfJtk/zd2O/vPguHn4TWA+9LAcJU2YEBgFHLkINOlq8dpBY2XV1BBA4Q3XJjKh
         wCxhFC0Of2pL6g8V3LBLKO/WpdwZNmAggBrNlGoGzeNKSIgmVBiF/SoX+9KSl4bnwiAo
         BOkQ==
X-Forwarded-Encrypted: i=1; AL+hErHXpXPBRj8ipT3cfgRW18IEPlcoCMNRFG5mBRTfHDzLOrEP7VX+a0VaPqyG5bTGKK3TKFpEx2wCmQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGmxKEe2G2ACbBrKFH7UMvVczHxKjuJN8ORh3Z901w8NAejF+Jd
	W78Z/zXZ6S5Z2bUbZNEybHTPsVKK7tHfYjqT3ZnxC4pdr0iu7jddZfwC2H8UnDALWBE=
X-Gm-Gg: AZFdTZe8VlZZGPsmZexPmKoUgu7/mK0JW4J1kon9zsDX/V3VIjDhpCDCjNFJRXGkt7W
	RV/DnoQsPzcgqiFlPJEWBZYyL1eQ1JLI+b2mAaDsABu8KUA+nCiFMK+aHU1MCPo8MXIoIXZUDCj
	l4K9EwkOR5P6+CtGq42wgs80/iiZ8cSXU0jy5f9eCaouNPiRHGa7+k5oS3r1028zqKQkp2Ch/Iy
	qGieY3dWKmf9i+Q7INF/uBdG1f9Y+qjcL9vrWDotXTQZkpLFFtyfmR4dx0/JffBeQI/pB1aXIDx
	JSvSPHPyaPgzlW74+23Yv06MtoBo1pb8fIYcETbwyGov8lPUex9wodaY3jHUP5g2eeAClVn++HH
	hEQ9wPlqNY0dEVSLho1wRKNHI2QN3xtF5Q1J1+oMgHUSStfwB2j7asBG7FuMTk0sOeQOw2TUe3O
	Vw0/BD0d3n2+tyqdxOo+FxwXQMcGl71IstDmGQfVYOaPBEdz6rAjZoRNeLSrzHc0QQ5ZsyjdPF3
	oDvVZ55HYho5C08YHjFXdhrxCS6LuoshpZIsryr3YhxNbPMXDD9aQkr/fWEAqR6f7r2hziZsFNv
	j/L/+FI7mf2dtzS69e+r6gwVSAOV/a+45kTaL9sDFRhz1d9BZRBFWmekM2aAaR9+jkFevHc2n1c
	Lqhel0RTn/zIVxD5SZZI9QQ==
X-Received: by 2002:a05:6000:1845:b0:4f1:4df7:5270 with SMTP id ffacd0b85a97d-4f14df752f4mr10553249f8f.32.1798220825206;
        Fri, 25 Dec 2026 09:47:05 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm18825495f8f.0.2026.12.25.09.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:04 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:03 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 4/9] dm-linear: report holes of the underlying device
Message-ID: <c5d4a79cd0378ced3ac7d9766a6936f1f3519c61.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

A linear target over a loop device, a thin device or another dm device
reports all of its range as data.

Implement ->seek_hole_data() with dm_bdev_seek_hole_data() on the
underlying device, with the target's start offset applied. If the
underlying device does not support the query, the target is all data.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/dm-linear.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-linear.c b/drivers/md/dm-linear.c
index 38c17846deb0..3dbd173a40f1 100644
--- a/drivers/md/dm-linear.c
+++ b/drivers/md/dm-linear.c
@@ -150,6 +150,19 @@ static int linear_report_zones(struct dm_target *ti,
 #define linear_report_zones NULL
 #endif
 
+static loff_t linear_seek_hole_data(struct dm_target *ti, loff_t offset,
+				    int whence)
+{
+	struct linear_c *lc = ti->private;
+	loff_t start = (loff_t)lc->start << SECTOR_SHIFT;
+	loff_t ret;
+
+	ret = dm_bdev_seek_hole_data(lc->dev->bdev, start + offset, whence);
+	if (ret < 0 || ret == LLONG_MAX)
+		return ret;
+	return ret - start;
+}
+
 static int linear_iterate_devices(struct dm_target *ti,
 				  iterate_devices_callout_fn fn, void *data)
 {
@@ -201,11 +214,12 @@ static size_t linear_dax_recovery_write(struct dm_target *ti, pgoff_t pgoff,
 
 static struct target_type linear_target = {
 	.name   = "linear",
-	.version = {1, 5, 0},
+	.version = {1, 6, 0},
 	.features = DM_TARGET_PASSES_INTEGRITY | DM_TARGET_NOWAIT |
 		    DM_TARGET_ZONED_HM | DM_TARGET_PASSES_CRYPTO |
 		    DM_TARGET_ATOMIC_WRITES,
 	.report_zones = linear_report_zones,
+	.seek_hole_data = linear_seek_hole_data,
 	.module = THIS_MODULE,
 	.ctr    = linear_ctr,
 	.dtr    = linear_dtr,
-- 
2.53.0

