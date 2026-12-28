Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495036;
	b=TMAL0jWj9vQVauqtUvOPqdfGeT7cVtVuYrpiL2eRGBMNd4Xsz9JfaY2IwUBrpMfci2IU
	 xWnJBB6bFv6RmvMmzKbiyHr6SG6CY65APR7mVBSqlp+jzPAt/ZlxOEoMk2Xefz5rXiUx1
	 mL6x5XwxdoD9oERWnbd63KypjE3fJjePrYJ0PJ/7QCf0YKXuWvjzAbSpJfz1ol2zS9a3A
	 Yrtu9fzLVic3sHDKTZVFEjZ4EUznqVFSphpY3T8fSgqABM6tSxaNsLRar6B6zoL5FlXyf
	 Rj546lgtI/HiItfWSufBWDeRhQxGxZ6+sPaEwIDbJHh6L127UbW0cHG1HQ3TWXFomMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495036;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Y0SLNdG0WV08CH+YRnhFWPcfW12YDjAE9Z0U/w2tdE0=;
	b=rewxtYeY4nk/NLGaNO6Wko3hzGvDF31WlnUcIQBGizBR8jOVoyCy5HNIBAbok/jKpv7i
	 7CFgMFiZ+I5HxxjgEFSBQzmsHDmOvGh88ckgwShAtf+93thl5mwMuiP7O2rd3T+/BBeiy
	 +TW15XJXBLShWV3eDSgMscZW2o1T1lZbGklYnk9u/17leUfGqtDu5HXY+q2V3g1C50JiR
	 Ey/3hmHhR0mLCVatu3kTZf/Zl/6i1QRTYL80wyr4p44bhdIIbMP4nz/lGI0o+VlJGjG3j
	 50koHyekLqWjl63LKFqHCNmr4GzNLZ6gL+ktIKpLpz9vvqW4NuuCFnoL7K1MA0CH8lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.win;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCF6606A335
	for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 21:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCF6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.win
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8664d69383eso4075821a34.3
        for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 13:57:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495035; x=1799099835;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0SLNdG0WV08CH+YRnhFWPcfW12YDjAE9Z0U/w2tdE0=;
        b=fwyFz/FdMDgiz07NYCWIzHE5lfZy+4wBVT11PtVMukXEqhuZK9m4LDvVMD9GYrHSf+
         eQOv6uyl7ujDqCUpOx0JI7rCQUn3ySA1M6iMIWz590i3AhPT4httG7UpqCvr9uA6ksZ1
         tlQvZe1DzRETlPl1L3RoPb1LdlB9g/0unB9SwHOIPbI2MeQ77ffm0ycTTM7es1wykwVG
         tGvmv7lJJseFaPPnrWrZvi2ZjrW1czOLKek/2jTzB1HEteVnXGWDT52E9/DQeKzE8ohe
         ut3SBtQAoH93mFwcjEirG/ilR76mTYq/PEwHznXeYIq1oEj5hQlhBdN2mR9nqQ9q5Jgj
         W9tQ==
X-Forwarded-Encrypted: i=1; AL+hErH0x5yXtTxqg0j04eAySEF9KLge8SUOCxvG8MtOFFWxNZlCydiKzD5viIJCme4dHDSZwRSrQK5YAQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHpO2ts2pk5bCDcU94GOhXzWDfag5erNDqU8DfJTxdC0gZ4jTeD
	YLvivPuCIcWwZe5Sk9XSlJD2eqXraBlV2z0AkGk9dxiGXf1UP0IwFMcvOde1w7foJe8=
X-Gm-Gg: AZFdTZfe6iPPKu73TGvYxODS9R97V+e9P3+qoxYwuNLXNU1Kh5KJU0Z4wEKwRgCkSc4
	NQWF2AwYdHX7Q4GA4FLD7Zs4rJLhfn0xVTTic7b7jtuY5W7ar8vwk7ooL67LLjxO3xDhMNrrfnD
	FlVC9eX9N/zrThDsdR40wUlUrK87gYmmfFmuZm5gqPPEgiwoUES1mvqL/HccJOR+JKlHZAc5/4y
	XKPJva3C6Ll4yXoXiLRxYJ7IpARQkoln8LvKOkcjn3gGfdMqggjt+nFum+CDouVnG0qQQQ7R2/x
	fBRdtaDP8vu7FX3uuTQI70T2uO/fBOZ4EQp81WU7sYNYMI7on+fu2XUnlz+zQv69alDEXrtxOmO
	pyAIv9lBSadjuHLc4hO/b+PtUzj7tNtm7OUiNUmDWwGpgBMJvke4Ay1zPESVYxKdT2L+TCisca0
	nqA+/UP+CwTGSQ+DcbRlUCtXs/atV80oQFKzgkF7kuWdb/1Dj7EBbtsriHERRCFdcRM2mioG+V8
	QUajSM/GGYJ/iysLZ2wnX9K1aGyfOQiaL3XboSVObBJFp+wy5zob0grRDqU20Uzc6l2HcEBEQb+
	imFzeF4KoDBWoZOBPaz4AC/8mU9NcxITZcqL1Z1L1OFVvrZbE7EYegY5mMQtV9koJ4Dl8DQJp5l
	F/9Eh+A==
X-Received: by 2002:a05:6820:f48:b0:72c:7084:600e with SMTP id 006d021491bc7-73ac3e114dbmr14529632eaf.16.1798495035147;
        Mon, 28 Dec 2026 13:57:15 -0800 (PST)
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com. [209.85.161.42])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18984797eaf.8.2026.12.28.13.57.14
        for <dm-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 13:57:15 -0800 (PST)
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71ec031ae62so3131327eaf.0
        for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 13:57:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFXWzGgeuaagwb9H0zyo6A/Du83BQOeLizBA9LS5oLZUJt/I2MR4lVD3ewDv7+awVok7DcgED1E3w==@lists.linux.dev
X-Received: by 2002:a05:6820:216:b0:716:c1ed:fbd1 with SMTP id
 006d021491bc7-73ac5af123fmr16464855eaf.47.1798495034103; Mon, 28 Dec 2026
 13:57:14 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227070123.46943-1-laveeshb@laveeshbansal.com>
 <CAOs+rJWbaco7D_XXr6hGpdHQwVu9D4f=T=S6fGB0d9qJaX7Rmg@mail.gmail.com> <20261228165053.61374-1-laveeshb@laveeshbansal.com>
In-Reply-To: <20261228165053.61374-1-laveeshb@laveeshbansal.com>
From: Ignat Korchagin <ignat@linux.win>
Date: Mon, 28 Dec 2026 21:57:03 +0000
X-Gmail-Original-Message-ID: <CAOs+rJVGg-8xr6igQkYGMdX9vpKJrLh2ss+OoZCh-_h8tYVh8w@mail.gmail.com>
X-Gm-Features: Aa3M54o41cTr-FXCbDoLwo_Nf8J-og_yIyzvfMHdhlkTFD3h06trzUoFMIfiPRM
Message-ID: <CAOs+rJVGg-8xr6igQkYGMdX9vpKJrLh2ss+OoZCh-_h8tYVh8w@mail.gmail.com>
Subject: Re: [PATCH] dm-crypt: fix sleep in atomic context with eboiv and elephant
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>, 
	Milan Broz <gmazyland@gmail.com>, Eric Biggers <ebiggers@kernel.org>, 
	Yu Junzhe <junzheyu1@gmail.com>, dm-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 4:51=E2=80=AFPM Laveesh Bansal
<laveeshb@laveeshbansal.com> wrote:
>
> Hi Ignat
>
> Thanks for the review.
>
> On Mon, 28 Dec 2026 12:42:08 +0000, Ignat Korchagin wrote:
> > So maybe the optimisation for cbc(aes) belongs in the eboiv generator
> > code instead and the patch here just disables it for other ciphers?
>
> Do you mean splitting this into two patches? One would use the AES
> library for cbc(aes) and the next would clear the flag for other
> ciphers.

Yes, but I would agree with Milan that if the only reason for this is
to provide compatibility with old bitlocker we should just simplify
the whole thing.

>
> > > +           clear_bit(DM_CRYPT_NO_READ_WORKQUEUE, &cc->flags);
> >
> > Maybe use pr_xxx() here to notify the system admin that the flag they
> > configured is being disabled, because of incompatible crypto
>
> Ack, will do in v2.
>
> Thanks
> Laveesh
