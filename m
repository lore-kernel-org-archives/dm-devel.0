Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797953248;
	b=TIxeAs85Hcm6wvyTKZnQjwpLp9rMlTMJ4EevzFQnYEXYIGmQlJ5EYoJUDhaMJGkDqjZr
	 X6WSjygzPEND3SMp84greIBwma4YWtelSca8RWYvIlTUBZPzzn7Viux8Bzu4lBMzxEsnX
	 M0UC/GaySCUoRLwvARko8shOWBTIbrLu6HE9szpgMIEsoDPJcM9grBERfldQoFUnQMzvT
	 b07JyBEqhdTgCcRhhe0TDZsRUF78AQvls8mjIoqbJBC8XO0j4tF7nFmgjo16KCy/GQ4CS
	 8bojHLvBAaxyYLFRsuRxc4WIbXWp/YMCYmATlxyb021yb338PVarQaOrd5T2YoJavVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=wQ90XYRDCjwxvsHEqN/Xu1OTzBQ18icSNBdCuwmjV64=;
	b=AX4PxcBtO8kl+ePoIwUH27iCmUAaFlGp8RdwuEFM1uz/PTlxq8pRD9xcVBar6BjwbXyo
	 NKgy+It+d97+/aLa/BB7N8JDOYqKZR1HDlIrLvDxY8mgHJG1VavYyJr6EjijZU4IIt1C7
	 DMO04bHwCHaGnllok+mLIc/xeBmy8B1aD8WSpYbBKNpVbGKLmZdToF+OCRi2lxGf4KgOY
	 Ms7H2AIwd9NhOtCgPvoJGwlg+beMB1G6zTLAcuxH/CnYWbKohXDUrGI8/CGVwdAn1QhDe
	 PYMExQvTVd47UPNuZJ0dOMJv7WfZvCpPng23WHribBjVAbfIC2zmSnXEa+pr+oWiRHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGkdkFNx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC31606A31A
	for <dm-devel@lists.linux.dev>; Tue, 22 Dec 2026 15:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGkdkFNx
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b909fde9a5so2344367b3.0
        for <dm-devel@lists.linux.dev>; Tue, 22 Dec 2026 07:27:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797953247; cv=none;
        d=google.com; s=arc-20260327;
        b=alqTFBhG5i/qsgjtW7lS8Zjri+EY5VXnseF+TcOg1CpEPkP8S4w/dL0AvdgGftHiii
         O3brmIXJldAEPzGTL3VwTVO+YsYsDy5KSexL9c9QPbUp/Qv5hys28wh1jyJGpxc9lzbK
         DQ5yxGo/ppr9+xx9RxeKms+STigMGy8KVb0mJMyEv83ENiTTaIT+wwBr4l3C0omaAWTu
         zEOau+r8rJZ/cGpBiOD7r0WB6voT3tBcdZTXgHp+vEEqILZueJRJftR8cfSoxn9rKFaN
         v05SFIlwDZwFHuJqm2zik2i5n7BMeqrpE2u/QWtWV5IY/EOanGVtU9YPXjJHFty5sH7r
         hqbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=wQ90XYRDCjwxvsHEqN/Xu1OTzBQ18icSNBdCuwmjV64=;
        fh=IxFlxuxH/3Tp1YjwLe2WKCGYHzYQKiHvOsw/VOnMkIQ=;
        b=d68zjEeIWZseTtpJ9dFgnnNl500vOcVgZUmSmxSw1gXkjSxkjsRHYCXYu3WhT8vNHe
         p9c8WR6B8LaPZQ+4Bnya7XZUzN+dBf6cyasSpivP8G5k3QGFGizyUOmanBXMCr9yfG9a
         Elbky3PF3QxcHOVGLnpRxbfMJ5iovannRpTtjR6OP72QGsE25vtnNo38mrYEKgq0chlh
         zuaeCLLVeNLL5Z2VT2OQgn+vE6mteukAVCX1nZ5ZPtGbQfPBEqlXtpn5wDZEZsFdNTtB
         Sr7J7mWNYd5dqQqeh1XHVOd1EuRlkq1fTwvaIFmnNc0cHzuL5sgQKY+F4udF/IeBQJTv
         nFtg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953247; x=1798558047; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQ90XYRDCjwxvsHEqN/Xu1OTzBQ18icSNBdCuwmjV64=;
        b=CGkdkFNxToLXLZk9PejBOA2u2p2LgC56WX9zlrBvbcNEeR0py4kMcWfEEHHKbxaarx
         ti1zJX5yT90Eump1ZIBARtGjRVPEegz02ajs3TlUyNbCS/hum518pBbHGhQxSycy5xW+
         32+7nAxh9dGp+86zArsbgxLUrZWcE9LFyEL5USnloyGfU38RXT7m/zxno7omD8CFgpLT
         u9rNOZDSVYQrLR4mxLeLNpCkBIAkZ7Uer3mzyEqb7qUXZ2h756p48KMlPcKG/ccPOQ27
         YQi/BQj8cL6RA2Mrlj8TJg5Gn5p13Ul6VegxB10nu+WUXuPmo1bEY0WGm10ponl+9aBw
         Aw3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953247; x=1798558047;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQ90XYRDCjwxvsHEqN/Xu1OTzBQ18icSNBdCuwmjV64=;
        b=d1WShQUJzjDqmPFwl5KzCUW2QDPa1jiarJJFbiDGA2FR7h3SPvtldFcvDEaKFaUdKm
         Qej1cB5HeQdbj6WnjKBF9Zyd4yibzgQwAn0fpIRi46NVZqbj+9LDC4VrPPoLkkyO53/H
         hB1QGmQh/jGiRf+M2LkA0u8O5gsn/u5biu8e6xsQybT+Isp820KzM1FrxhlD/xebweae
         8wMCXE5Ai7sf6yaE1nzQ+Km/NGxlWWMXlgmIM1bxgsONB0L/2VNqxbduXsaTH8Y1i7dm
         lbKgjj3e23W1jx8WL37wJE6EuygcjQen2sk1ml3I39Bg8u1ZBNPHCoCpVcIfSi6s6XLj
         qkWA==
X-Gm-Message-State: AB4q+uHMnEgtg6wLBaWXcz+txOZZC/g4SGPf6XO3FV9Sn5iwLwBCsdwi
	VVXWjSF8zHwwIj5um9rlg6mSHcWtg6kp1MgROO3G1D28xLsh2PDqqMizu43HL/dQaUqWljltH1+
	479zwcsMB0GuYeRiVDRTaS1EUgBZQUW8=
X-Gm-Gg: AZFdTZeQdL9GXiVBlNDj5BP/50HPKLnarSPI6JCvdUk1vksvPsSSeXi2tPVdS4pn+gI
	RlhSb9XNAeKMI91dVyREws3y92Z99WEROzI65HAeBaLHAXSGzEpZT5CCA91Md2xGuiVCiYYHvE4
	iJpz+5a27FOj/qa48FfSpYDvdpzbmKhxQTqAkzSXRnhNqq0FoGDYpquVTFwiL5ueYK5ol64EUw4
	HhYx0oVnqKm/36qTk3IMT/jbi3d9bRdGEL63uJ3FJtOQnI1oZuMYEub6slC7m90kJKtqTCDJKT4
	nCW/5bFY83EWsD/7p56MsCXWJoEGmQecMje27V4TMF5ysgJiZeRQ63Bft70+GuU6d8q0jPKqYed
	X5RhwcQiSv6Pzx9bE7Ji07dINmoHoaUVcFqnd9hWUF5cwDKkeXol9zMpVhhRVdJcb4lmXXaY+P1
	1jrFA=
X-Received: by 2002:a05:690c:d91:b0:8b8:ff78:a8f7 with SMTP id
 00721157ae682-8b91938515cmr10122747b3.61.1797953247321; Tue, 22 Dec 2026
 07:27:27 -0800 (PST)
Received: from 501727144966 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 07:27:26 -0800
From: Zhucheng Zhong <249707737z@gmail.com>
In-Reply-To: <ayqQaBqH0du9DZ44@hovoldconsulting.com>
References: <CAFme0OQa+t4z6GwaKbtg1x+xT3uFY20RH567K_axTS83px3Ygg@mail.gmail.com>
 <2026122125-playlist-hacksaw-dc09@gregkh> <CAFme0OQhEYfFfgpKp0vWqSe=x=VkNu1=a27i48+k_T=Snxw=yA@mail.gmail.com>
 <2026122259-fable-autopilot-84a4@gregkh> <aypHoj6oaTQ4Va56@hovoldconsulting.com>
 <aypMiWMWAEACeNXE@hovoldconsulting.com> <CAFme0OTKghZpECAZFfXv0RFYU8xSZdj96XStyTvHEQVaeba3Hg@mail.gmail.com>
 <ayqQaBqH0du9DZ44@hovoldconsulting.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 07:27:26 -0800
X-Gm-Features: Aa3M54oqFmN4j-fWZaACkdoHwaZ7G6OTY4tglG2A0L1FAxjkHOXhuwl_m2Z8VaE
Message-ID: <CAFme0ORgJtRMPqJeV4w28hLkeqXirZ_okdH6X7-uUF29oppXng@mail.gmail.com>
Subject: [PATCH v3] dm mpath: set per_io_data_size to full per-bio-data size
To: Greg KH <gregkh@linuxfoundation.org>
Cc: dm-devel@lists.linux.dev, Alasdair Kergon <agk@redhat.com>, 
	Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>, 
	Johan Hovold <johan@kernel.org>
Content-Type: text/plain; charset="UTF-8"

multipath_init_per_bio_data() unconditionally uses the full per-bio-data
size:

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

Reproduced on v7.4 (KASAN+KCOV build, same config) and on 6.12.121;
with the patch applied the same reproducer no longer triggers KASAN.
The reproducer only reaches the path via the device-mapper ioctl
interface, so it requires CAP_SYS_ADMIN.

Fixes: e83068a5faaf ("dm mpath: add optional \"queue_mode\" feature")
Reported-by: Zhucheng Zhong <249707737z@gmail.com>
Signed-off-by: Zhucheng Zhong <249707737z@gmail.com>
---
Changes in v3:
 - regenerated with git format-patch; no line exceeds 78 columns,
   so it is not line-wrapped in transit; checked with git am.

 drivers/md/dm-mpath.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/md/dm-mpath.c b/drivers/md/dm-mpath.c
index d2e94b96d2e4..ad8d3bc4e79d 100644
--- a/drivers/md/dm-mpath.c
+++ b/drivers/md/dm-mpath.c
@@ -1266,10 +1266,11 @@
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
