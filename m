Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220834;
	b=ay5Sos209M1dlDxfIcVo37MKUegW24ClLTVafwPKtmasfaq8BNJb0+8XBUDXg/OAn6Zh
	 +PPczv1K/Sg4dS5GSNOPHhCPFwnVE/HKrClXmAjNfNgYPY07FWqlkeOzBiaU/ojEQyVAH
	 R7hiC5HrN5Naf11y+wjk5v/bv96Rp1NNCf+A3oQARu13mraUcmea/lLvCuMpE5li/PfHP
	 4Q88dcsFwRivTS7lMcT2zLuND1PKcMgMflYDmcxJUqNnIKygrN/qFNqx3zKyG6SAA0PEA
	 nzk/Vqnq5Jkm3I4Lt9zbhZkzFeHBPoi5DrDZWkgUO4KLDsBj3uO6SQqGZaQj5J6SZlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5+xB5sOSpaJvp0knC+MRgYvO/LtsC0O6nb4H5/5w4fE=;
	b=ESWxvGRVyOLz7qSzmiSB6ysieCFPb5nrCkWl4xFO5mdmn/c7AWEyCcqKLVtrzO3Ov+He
	 yvAFF2DQVXPyBK5/5rqLP+bMiAa22OxTwa9xWm8eJ+7+1YLTMiyz8sKc/zHYcLA+5MDue
	 bzoNncGfdfvsyEcCMY8hu1oGgkMd+PiTDYWWnHSbw2LMp1/lSEAQQtJJkNkVtd8q3eXfG
	 +J90soWFMunpTsxKbMYBrQ5uQkdmmFeSZlvkJzQHgKcPZSp+/fvjaJch4s+tPJ2WxmONu
	 PHdjVvsoLw9oHfNe50CY+fOyf1aSaQQuZdC1D7l6EqOHiZ2DWX+mZD9L4jBpgxLERnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=H19sht8y;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E921B606A336
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 17:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E921B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=H19sht8y
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso26381215e9.3
        for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 09:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220832; x=1798825632; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5+xB5sOSpaJvp0knC+MRgYvO/LtsC0O6nb4H5/5w4fE=;
        b=H19sht8ykn60VoI7kVV+R8ZJJL+eGdszwX8SYUlIEX1ctKHgITXBZ353QTqvja01Jt
         imzs9o2QLbPqJrUcVnFW4rxvx90t6P2TIxLVyMcg+0KWVGcByfO43BEcWDcRJR7UoKDX
         vUiENlx1suFd5qa/uJbbkaaeLDf+1dnW0XKCjPAQlrSKce4TqFJYbGIO7joF4PQzSGXS
         7c8wUMj+uA4M3srrr4au6IVh4VCgXVGudF48zXNPY72Rh88Btq+a0HrCvYaJvc0+g6Sp
         Qr4Ab7vq7zlX7Vrvy5yBquPffTnCnhU3zLosFy/XockvDBLHhHTPsdr5zd5lzFLxMj4c
         8BDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220832; x=1798825632;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5+xB5sOSpaJvp0knC+MRgYvO/LtsC0O6nb4H5/5w4fE=;
        b=VH7JSx1UVpRPPbvdhDThI4ZeKZ+vwQ2qtjMLbU/EdFsAflOfzysXloksETN0VmRclX
         AqrWojEujM5ICEQVvgan7jI5W5SZpvwlb8slAlOjbXXQ8NAfeACte3kpMwmsBCz6LUzp
         8F/QhgWtnakFxNFO/6qntBdebC0B0AXf7tkXClU+pdHxOO9PVdfOOnIrqVmhdhC+YMLN
         1sTBeh3zzjInTppKMCVa2AQHxez/C0dPLWNRs0cAM7k7/sGDhDyoA5iUYXYVySgydjfx
         7zoKSQFetg+r9Ft3kTxrUepwRLFqPL3CfP8Dgyz7Th7iIOQ5zxEXupOvkhL3csvlgjgD
         47sw==
X-Forwarded-Encrypted: i=1; AL+hErFYAeBmmXN+QPyZcI4HHERJPbBaJbGOJmZ58xpkY/SGCuldVd5mKbgGpdwe5oKe3xK8nAONOa030g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHcozK0AfqILHSUm/fV9oIYphmXsm/NGroaGzWQBDXoBo5bC9as
	14qQvYRuaQ+xz9Vt8Q4BNLKhIbatgyZhr5CpSHexZe3zBlalGh9DwHBrNR1pJN3+jxc=
X-Gm-Gg: AZFdTZdJJVVDugv1KtJGrFi4qy9j9oCDIuNGgxD3erUJeRuKNRtovsvXBhlXgjFrygz
	4NEAS0lqpaaMFtd7OrCPfIQg4qS6qI8F8qljmpJJ+0cwumIqsSuN5InsA5lzrs1qS7xCXqhxfEW
	ix+7zAA1slOWGYRXrxwPtlBfomV31aaVpzvtvWq2jesH83/rnOytS/ZP4t7RJu8hC6pfOEDv73d
	6iNnEockuNfejVECDdB2IdF6ItNBk73OusKkm0UjxrX432QbCPNyrW+EerurWDkMQgUTqZEIMqq
	TtMaAcI8EZvsrPSQDvRea/ZDLUIJJaLF93qQ3ozLO2azILnIctyt3YjM3kz/2XjHsd6vcl+Tdq5
	7OeEdgOGgMUnymT9Tm8GZxN0HvLY9GCCD8q3WclJp36wVjMJ2dIConGp/uDmd0ISmhr7DfcFKkY
	Q8PeIB2xMQyG9oupwSj9BJKliiQeNXjIut8jrroaHflW/S2btbLZfJRxxTcQI1/XTCMJgtenU4E
	4u/uyctQfiClfaoLFa2CclGAtJTAfKGv4PUsidRlnjNS6Ah6zMVsGQymfG7wKDVTm/Zvoc0M75d
	bru2FWqk86gKMqMI937jzoJ2YzccJ7rKMMLaywpB7IWYfJrYMii8Opp+9YG7VIFrL9+NJ9pmOzS
	TE6YddrccOcYkVS5AqL03kAuldYQ7vbiRZNBb7z1me8Q=
X-Received: by 2002:a05:600c:8b17:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdcf8d9d75mr220896025e9.26.1798220831604;
        Fri, 25 Dec 2026 09:47:11 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm523576015e9.7.2026.12.25.09.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:11 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:10 +0100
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
Subject: [RFC PATCH 5/9] dm-zero: report the target as a hole with SEEK_DATA
 and SEEK_HOLE
Message-ID: <91d7d2d276fde0174e6ab57785ab632d20f0879d.1798220518.git.lars.ellenberg@linbit.com>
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

The zero target reads as zeroes and has no storage, but lseek() on a
device that contains it reports its range as data.

Implement ->seek_hole_data(): SEEK_DATA finds no data, and SEEK_HOLE
finds a hole at the given offset. Writes are dropped, so a range still
reads as zeroes after a completed write.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/dm-zero.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-zero.c b/drivers/md/dm-zero.c
index 9a0bb623e823..edfd0b857468 100644
--- a/drivers/md/dm-zero.c
+++ b/drivers/md/dm-zero.c
@@ -59,6 +59,13 @@ static int zero_map(struct dm_target *ti, struct bio *bio)
 	return DM_MAPIO_SUBMITTED;
 }
 
+/* Reads return zeroes and nothing is stored: the whole target is a hole. */
+static loff_t zero_seek_hole_data(struct dm_target *ti, loff_t offset,
+				  int whence)
+{
+	return whence == SEEK_DATA ? LLONG_MAX : offset;
+}
+
 static void zero_io_hints(struct dm_target *ti, struct queue_limits *limits)
 {
 	limits->max_hw_discard_sectors = UINT_MAX;
@@ -67,12 +74,13 @@ static void zero_io_hints(struct dm_target *ti, struct queue_limits *limits)
 
 static struct target_type zero_target = {
 	.name   = "zero",
-	.version = {1, 2, 0},
+	.version = {1, 3, 0},
 	.features = DM_TARGET_NOWAIT,
 	.module = THIS_MODULE,
 	.ctr    = zero_ctr,
 	.map    = zero_map,
 	.io_hints = zero_io_hints,
+	.seek_hole_data = zero_seek_hole_data,
 };
 module_dm(zero);
 
-- 
2.53.0

