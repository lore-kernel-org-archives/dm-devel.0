Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740249;
	b=HTSiTFjPN/Z+MG6giPeOsxzz/rymjgahwD2fvSwUeeuA4uT9lnYOvtmivc9OzSwgXKAq
	 vyB2T1MT1tYQ3Zf/9jseq3uNAaTWAh7LedJ/an4W8ZYMerOCaYC1AFoo8zyCl6VWYSQnF
	 Dl/PaHOLLdltbIPfmVltd+WNAzgLu4E3FDUfRn7eTbznVpmBZCjOyrmHHgxxaCxmNzNOj
	 PoGiNTNhHUXlBb3KkUlbXnu4hExeuzcv4+TynkCurEXpbC5dRCXtPmLfjC8NAeQ0NZqY+
	 bSMfWn7NNBDZbaIN7UJQqjz2Tt/yKxE3Bj6S3G448L6KFyY7SNJCS7dAQdPO7r7DhLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740249;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=D6hjGhBLT/9VDqv++aoh1RzuHAAWUDMW6QcYglkdnOk=;
	b=WZbseP2N3CIfKnxIGym9zeeMehAzP1ifwBNIifMea96k56t4cNW6wtQ6lZ1LXvIInubX
	 6tHCL1QdpwkjDi+0a9y0y3j6kHYyhKnuakzC0hRAa8odkwH23aUaXSc0b05itY/vnh6Gu
	 WADXTM2/0OVrIGN1b6LNk3xszZOus9uChiMt4m1u7mu0BOjkj3ywRNMViK4QLzX5m+smS
	 lsDjLoTuqAYGC1Vr3/eGr1di/RoLoP7sMYu4tL2EQLFZ5w9eGVKkl4T19p7VZ6QSLK5xa
	 PG1LpQN2/7bd6DLoTV4P+KnhG5U9zuAQRoM+W3EkTWSLuEbeecpb7k7YBetGNM9H1qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I541jsYt;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF9C606A31A
	for <dm-devel@lists.linux.dev>; Sun, 20 Dec 2026 04:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I541jsYt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797740247;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=D6hjGhBLT/9VDqv++aoh1RzuHAAWUDMW6QcYglkdnOk=;
	b=I541jsYtirYPk9FsiznA+VanVqYPN75KyG6HUGD+GFtMOUq++hNUL+UFjg5BNuVGuWKKD8
	vK6D5LlIEKY94FKSbo2cJsDEeU85az5TieQ/ORvyiYrs879KMQy2lnzwzh7YOqDHx0ZOId
	gRGxabR58fIdhu8src9RMSEavvrI9Ss=
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com
 [209.85.167.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-438-WlMfPVq-N7mc1kTkA0iTtg-1; Sun, 20 Dec 2026 04:17:25 +0000
X-MC-Unique: WlMfPVq-N7mc1kTkA0iTtg-1
X-Mimecast-MFC-AGG-ID: WlMfPVq-N7mc1kTkA0iTtg_1797740245
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4dab94dc3e7so4312155b6e.0
        for <dm-devel@lists.linux.dev>; Sat, 19 Dec 2026 20:17:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740245; x=1798345045;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D6hjGhBLT/9VDqv++aoh1RzuHAAWUDMW6QcYglkdnOk=;
        b=aAyw0pa964E1LMXMJG81mPdmbYaWFe4F6lX2IWy/D3+hbroCLuMlLbTskJpJWLuHIn
         tSG0nwAVdZchnh/MTpmuug5CzbrGfIRsIciBTAgZXtpgLJeRWwCEZDmG3+luoSK4W19f
         SDZeP3K2Hzhec06AbyiNfKO/f2j+QU3jDBNw2vFpjpXef4XEGUc6xhpjvRu765b0wOoe
         90z/rZx6ZZ1RvKMpgZbV8vSbPC4nbfwgSJzhImyR1ck9JonWKKRWF04EeRvJLArrGryC
         DcAJnndBiAdt2mx0w/gQCQVBhQGMQF1Z/3AJFHOciOA5WfdE7ZeB4zbbHJ2k6byflAFb
         XMvg==
X-Forwarded-Encrypted: i=1; AL+hErFdNyFbU4a0NfBvjQTVtMqePOhaWUH7887xxBBuqtUU8g6HU4cCQMc6lYq39+/yC1MY/VIGwtESyg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEQw+ZwCmfEsmxGv/4v4/N1BwWPkQ64PFRV8Uu+qhhHi7u2qyd2
	1l68frWG0BGj08WUawj9mI5bJBTYA7BRkdRpQtf7FZHdP+5fRDZ7y48mDmetDys4GYmQEj5AWcV
	WuGb6PSoZF/p9jSQQS0MJJj85WLHwZLy6p62C9b3AvHSWLR8pVAWrlc+AEdEbMB78p92Lq5xZB9
	D7biu4w1WnI8W3XePIto9WFZJaGGMHhYjdXbA=
X-Gm-Gg: AZFdTZdCv5aE5tJCntCXjcj5GoaJy/IYhJw5lTaVnxeOviROP+G0dKHBs+LKzNz5HIQ
	DzwG0CNAwqQGfd6buk3jZIBKtOChF1u/GWYi4C+//KRxIenbQt9sgBDteiiO03DzVJIFXjUvg6z
	YNBCJ3SRheZDTvN/f0A930U23/kVapjd3E6hMbSm00h+TcUt9y4ubjtioO15PYk652jLMT
X-Received: by 2002:a05:6808:50a1:b0:57e:6f22:6430 with SMTP id 5614622812f47-5853e772205mr2726915b6e.3.1797740244923;
        Sat, 19 Dec 2026 20:17:24 -0800 (PST)
X-Received: by 2002:a05:6808:50a1:b0:57e:6f22:6430 with SMTP id
 5614622812f47-5853e772205mr2726905b6e.3.1797740244531; Sat, 19 Dec 2026
 20:17:24 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216123437.19289-1-gandhale@redhat.com> <20261216123437.19289-2-gandhale@redhat.com>
 <7fc31814f320b3046efdc8468312217ac3f8a6d1.camel@suse.com>
In-Reply-To: <7fc31814f320b3046efdc8468312217ac3f8a6d1.camel@suse.com>
From: Ganesh Andhale <gandhale@redhat.com>
Date: Sun, 20 Dec 2026 09:47:13 +0530
X-Gm-Features: Aa3M54rZH0908P1V7YfCik2qL6yFTjKxcLOlxEMvLpLB8S_XHU6EVmeaJbyqqoU
Message-ID: <CADDVwmBCoHgNOhn_dj5H-ZoG5dT4N9O_RuKR_u7zQs6gi6r+nQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] multipathd: add a flushing reload command
To: Martin Wilck <mwilck@suse.com>
Cc: christophe.varoqui@opensvc.com, dm-devel@lists.linux.dev, 
	bmarzins@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 0iDQWVaBokzJH4QzzCPN4lG46nPYlFBHTpItxiNaPOc_1797740245
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Martin,

Apologies for the oversight. I missed your December 15th review
comments when I resent the v2 patch.

I have now addressed your feedback in v3, including renaming flushio
to flush, rejecting flushing reloads when no
active paths are available, standardizing the logging, and updating
the documentation and parser tests.

As you suggested, I have also combined the flushing reload, help, and
show version patches into a single v3 series.

I will send the updated series shortly.

Best Regards,
-Ganesh


On Sat, Dec 19, 2026 at 5:16=E2=80=AFAM Martin Wilck <mwilck@suse.com> wrot=
e:
>
> On Wed, 2026-12-16 at 18:04 +0530, Ganesh Andhale wrote:
> > Multipath maps keep their existing queue limits on a noflush reload,
> > even if a user changes a queue limit on an underlying path device.
> > A resize uses a flushing reload, but there is no command to request
> > one when the map size stays the same. Users must remove and recreate
> > the map to pick up the new limits in that case.
> >
> > Add "reload map <map> flushio" to let users refresh queue limits on
> > an existing map. Reuse the flushing reload path used by resize and
> > preserve the behavior of plain reload. Document the risk of failing
> > queued I/O and add a CLI parser test.
> >
> > Signed-off-by: Ganesh Andhale <gandhale@redhat.com>
>
> You have ignored all remarks I made about your v2 1/1 from Dec 15th.
>
> Martin
>
> --
> Dr. Martin Wilck <mwilck@suse.com>
> SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnber=
g,
> Germany
> Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
> 36809,AG N=C3=BCrnberg)
>
