Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142539;
	b=NJ+dgYSzKw52fIJRZOG18HIRDj/tcqjEnZSZQnQFNsouJMvFqTYKpTgzgwOZ20Gqz/AM
	 bMP0Ed3HCPPQN/s7XCgJP4+1t/ItG6aVaG2bHiBfdBQUzunWRDQ1xbcDqD3ASWNrlIdbp
	 oUwbkm2Ihl2OJLNA8CZlZxWHoMJIzYQgQimOh6ZeMInEjjGLfkjAvoasMhNjoSgBg/bpz
	 dstak4G5nvD4j267tuNGW+JXsN5YCq02Q23psC8bJiKJzTaS4Gsp/W2JBsHFpKk/ZsONT
	 Hqxv7JTZ6fuWJ5n+GqdjEY8ynqVAuiOWbIlvAXJaIPGMEfiD7foPk180+EgWy/vzLew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BCfG/FkL/pPpYQlGiIKXgOIXArv9GYCZiKjFnjJTtlE=;
	b=YyTHT8wiivOS8kJIwzPAefUu+ohgMtwYjjZjLexrPGepDg4BwNNurIhtsikbJjpHl12M
	 K9qbNQtbuT/mtsBykAiAZbMipq2eYppfp5wyoWptT7EZkn8OfTyvHBGJamTml/mEWfTzu
	 j85XmEyJt87BPCt7uS8KPGG0TvxC9ZmkiwtxsHepggNrLNr4h71B17kDmx3V6kf70h82Y
	 eKiQ5inFA9jaKYimZZ3yoN48GSEoeuU1tAUm6xyg81mJT49OV+Gck+ZOXD+RvvJ/xG3tV
	 qGBJajh8hkUSaErBVe29QLU9/OVGTjhDrhRa4pDgHHy0uyimodSDza2YZTcEElIMpyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9TPSK3j;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF7A606A339
	for <dm-devel@lists.linux.dev>; Tue,  1 Dec 2026 16:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF7A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9TPSK3j
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a8eed31158so1022843f8f.1
        for <dm-devel@lists.linux.dev>; Tue, 01 Dec 2026 08:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142538; x=1796747338; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BCfG/FkL/pPpYQlGiIKXgOIXArv9GYCZiKjFnjJTtlE=;
        b=y9TPSK3jPilPrr9GTV4ABrfGo1a8E7TuWXnUmy3QKK0QywCVzvCP8yjSl7Z4SjFpXI
         ub6GlznTfNbpE5chiqUpZEzMmuTCDXxd7h5VFZtt+vqZjkam7o+FlawqpuwvF7QzI66R
         evvLivyqGOf8xG/dJkSkqxnWisysLGqzbqknw94jowCid6/97dXQfKOJQSv/NUFmW/Nr
         BglHSRBt0LhdwNJzVnBtMU8ej9dNzbBffPk+u2k+ZzWizlJqgOLVUbKo0X7aPnakjcw3
         Hd4OFsb/kLMp6cfUtfiadjJ/uABjZdW0YBTPU+kxgQghWmhYM7Qi9lvwFY62t0gzE6+v
         CyZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142538; x=1796747338;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCfG/FkL/pPpYQlGiIKXgOIXArv9GYCZiKjFnjJTtlE=;
        b=NCEbxHKTWpRw/CtXQ9lpLqP7TWikSvdMpDys47RUsyCSSuawlAheDzvGhMzmYs+l52
         wfAOU+3rkhpyU43ZddqvJr8c9HRgVs06qYHUzWz4kz5r96hlgR4EtVKukzFndatuTqn5
         8Ze9tjgyw97OFlg91fZEAHTGVqZrNO0O1QfNVSDqGNNYdx/VEBwfW+1ESCLbJklXBcQ/
         BFAXi32J5Ouwykw1HR7oRcfK7w7aBqYSvXjI12V4/1KotIHFQyT5ktErw+BerI9wUoP0
         SR6v8zUoAKHVkYmRdSEpjaTvyWDWrnC+26Eox0dNuAweT1MLTaZjj3rxFgnpX52ZkazF
         I0rA==
X-Forwarded-Encrypted: i=1; AL+hErFR1H4ncl1uBNW6PROBfTZ7hkbPH3aHk02rgvJgN5EgQtwWa29JCMEghqTN99ERxh8krcmDS3N88Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z83zco110wZVOYdt22Vi1ljXrSX+YYSF5GSw20ld9rA67XUaN5X
	8d293HrrJtXCiwXlTnTMjjzFGfiSpGYVKxZztPtk039b0dXXXXVeWGo=
X-Gm-Gg: AZFdTZfdMvJP3qQKVjKJxC7ssuDh8LnbG6QYU2sz0zghYy4tI9KJlWc53wG7OOwIWlk
	6yzu1PJrhumOgk9nh/CLUVJ5VIgwlcohFxgXhMO1PwJmK29GDm8WIV1Rbof2e3QmR9Ay8vRZTbU
	trkDnOBK+kO83iUZKxINacfRXKdxuZHIF78GbRSXITsoHCeWQrtkHnlf9ghrpzGQVbZH64lEndK
	Gs/3rCg5J6ZT6xl13DHGd1l5iK0qzJddPYO8Cy3AX46gaLCgaidKxDb3MOAQYvc+yz/82CQo8cn
	kC2mydcObxTiQ7aEO/AQzjVtgLRwj45k5z613Z+3O4nsnFX/Yccn0gTsvpXVlBvcW1eXWFcoJaG
	YrrH8Hoa1W2HI9RqHXZm/XytuigqMpXfNzIzK41NTDMvguK/sEveTuBBZJMpYlF8yPl0nka+z61
	Al2dJhcHp9wtZLe7vmcA48YsEXIbkdOKrTt5rZW9MvU8GglnUgplVUezoz6eZB9H2YDhfdv4VKs
	Rj2oFVWwGBSrz+tojvn54dcGEj7d6m8KnTcYyvIhAZu2ekFbTNpJI4/2vbha0XctMpu4U15/A+6
	fHaOywgm0C8pWPh+QWS2lC2l5LN9qDxmkCCngYq4K/5gj2OVvkaE7FHzeYIM715Dgvb3Ak0JPA=
	=
X-Received: by 2002:a5d:5d0a:0:b0:4a5:d259:4c57 with SMTP id ffacd0b85a97d-4abab7df50dmr85809562f8f.2.1796142537697;
        Tue, 01 Dec 2026 08:28:57 -0800 (PST)
Received: from localhost (252.red-79-148-213.dynamicip.rima-tde.net. [79.148.213.252])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ca120cbee5sm4296325f8f.32.2026.12.01.08.28.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:28:57 -0800 (PST)
Message-ID: <d438d2cb-3ad8-4048-b361-ebe6016b56ec@gmail.com>
Date: Tue, 1 Dec 2026 17:28:56 +0100
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 5/7] multipath-tools: multipathc: print version string on
 startup
To: Benjamin Marzinski <bmarzins@redhat.com>, Martin Wilck <mwilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
 DM_DEVEL-ML <dm-devel@lists.linux.dev>
References: <20261125102605.82009-1-xose.vazquez@gmail.com>
 <20261125102605.82009-6-xose.vazquez@gmail.com>
 <e187be141dc1e65cb643fc5ba77c4a1cff536f99.camel@suse.com>
 <206823f9-af78-4838-bd42-dd5e7b2c8093@gmail.com>
 <8b4ea279ac2533e66eccd31e49af8bdb9a79ccb9.camel@suse.com>
 <aw2cfMcolZ6cAGyV@redhat.com>
Content-Language: en-US, en-GB, es-ES
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
In-Reply-To: <aw2cfMcolZ6cAGyV@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 4:55 PM, Benjamin Marzinski wrote:

> On Wed, Nov 25, 2026 at 06:23:01PM +0100, Martin Wilck wrote:
>> I don't want this startup message, sorry. multipathc may be used in
>> scripts which I don't want to confuse with stderr output which will
>> be pointless in 90% of cases.
>>
>> Implementtation of "help" would of course be a welcome addition.
> 
> I agree with Martin on this.
> 
> Also technically, "help" does show all the commands like the man page
> says (so does entering "hlep", or any other unrecognized keyword).

Fair enough, drop this patch.
Still, it feels a bit odd having to rely on that trick just to see
the version or help:

# multipathc
multipathd> help
fail
help: not found
multipath-tools v0.14.3 (02/05, 2026)
CLI commands reference:
  list|show paths
  [...]
