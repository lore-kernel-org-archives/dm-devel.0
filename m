Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941480;
	b=cTwvtpc3TF9gqUWAOPeiwIm/SseJ82n8I7wYO/6Cq4wCTFyQ9W194P17ATuCnl5tgfls
	 P0O/rlmmm6q1O72nIbpTAt9LGOuZjxtwhYB/QTXb8xT9Y/2TR8yabqwcn6D6wVKOZlr0u
	 1O72jD3SUGlXE7TShUQReRuAgfeFkj1cZ938VMRk6ko8O3y4nsYTHrlDucDdPDy5Ydioz
	 s04iKxlp5RcwglnsDKQ99bvq8OzRYCaAzDSul1wWu8MYh8svxfA7eNbrYw8G0QA+K5nXZ
	 rT5a3hUg2tueaau947KAYdz4AIgo6M6l+BacAn5XtRQadQaTBv+zP4K0DE/rtO7gFmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=PKyyHQJqg7A/0O2Kr4ngcCCE2iasiXKbeO/lL9gfrOw=;
	b=pgN2pBWTmYxZjIxT6Ol03BG6CRbVD2yDXCBMCKwYg/WQIGE0+KDAWacX4IMckRKZuHJz
	 UH3gAy0ZaAlIJfIGFoaxmhKu4Hhl5g6KLswBc3BncL/BAgLIM/ZyCAtaby3bkuErhyNMc
	 pEwwwcgih79x5L1jtHoDqzxVpXpd9i9/xBZQ8wBOrKENs9llD44qUZX+KcpKCojWY2ldf
	 I1c7aOXd09RkYa0eynxCvC/SOImy31k0Kblrtp7zuBljVI66TKJnrCTt1UbEfhdX0DiH3
	 Nd1U3aUBQv0ihsJoysMyP8pHPur2fj1X3T8HL0E2YXN3yZIQCwFuZF7XaByZgkeBeuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JXZKqP1Y;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35694606A31A
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 22:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35694606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JXZKqP1Y
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so115216f8f.2
        for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 14:24:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796941479; x=1797546279; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PKyyHQJqg7A/0O2Kr4ngcCCE2iasiXKbeO/lL9gfrOw=;
        b=JXZKqP1YcwN3xutCVIt1KGl3xWIubbz0h3wAdm++1ii1pHsF4MzMgAtBdxnFDLjWF4
         TjS8S7Psof8yFYwrfmdOcJ7BE4hPHHZO3ERRrRCWtO0tSaeaQ+Z3pNK38QF7hlhS5PdH
         OS/y0pzIGyjYTcXWPF8vCP8N4DHb6UjVNHG9ILk4q0nuEXHPZOJCbAvJdRhYLKKqBmBW
         HNDbloqPYqZK8nzpGWkciH8xDg+TJB4AZD0vjkBBeWr83k/AlXnnWBnr5q9t1KQQXxS3
         5+WAIfDkbWsb4Py9fu7XnTAtUHca9JQ5h1l5k36LMt6Z8O/FhwjuoE3SKn+q76hSX/TV
         TZ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941479; x=1797546279;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PKyyHQJqg7A/0O2Kr4ngcCCE2iasiXKbeO/lL9gfrOw=;
        b=J+RNRhvf5kbUhp5DV1u52GYmoFID00qCY8RLl8WKAwWXE7EEYkVil/39ZYyQxBaPaF
         CMcSJPjbmVYcJ/lCrbyKCYExHXFD1vC9KTjNB4Lg5agMo+uqZ+82mA7hsdLrBbIxwpng
         0I5DQvdhahC8KMCBuGqe2tbY6gnXP8VXVrn0I/nkBlwf+yfLz0HMzvxmIfhdvYyptOWs
         IMw+QIt0dvNzuAixXYDx6ta8ymDDJV889Hiuec2GPkfXSiXvdG6BDBY9SLbb7ic3FdBu
         ps10h6zWEBen0T+lrBkgxqoPmBkt+EXVyOKSuTJYmsGr3yam14UA6xtQUdmODI3fI8Kx
         ahOw==
X-Forwarded-Encrypted: i=1; AL+hErHWgNmKX6VfJnpl21fnHQg1tFpjh6ne96aHugj7ZPxYnIx4OgNDn7lZFeYGfypfLW4S8OnUnkK3Mw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGTfAaT9Z+e7b4yOxeTm4O4r1mQfQX5CFGR4JtWxMxeilzHTFFZ
	B0FN+tmXTgfEUoxMYKVZNrpW3kW1+kTAI+YQt1i/W2T1ShCIw97NzPKhjQL0ml+DVsA=
X-Gm-Gg: AZFdTZdCM2d8nvikNzi4p218Rq65b8w/pYIy75uSS59znN7Xsf8o6Le2zYBrQljy000
	q6CcurOjE2hJK7InbncX++whSr2zC3/gYRscXkYGG6DjFgWABqLHQ9RhkjCsB3OLRbIUQkyUEOI
	mQH9qtw+33RDy9OsSe+rZjVcvKBTXR3HwIyvQI+5uKfEH+P6k8BQ478lbDb6EajhQo92IfvjAYc
	DEP5QVhEUUmAXpWUxdS3YL9Z6VyD1xir53ZDl/Rieh03VJr08PU1W3aQcbudql0bZKBG8z1g5Qi
	BqMiuzKyFPGb+lVLjkNgalVNE4kak3pDbW0v8FJ85Qv+wB6rit6/n5JJZz0l4XpAVY9V8NV5leM
	3qRGA5169Xasv38rk3ugSvri9DuuCgYradZ51k7CE6mA0wKlZeeVfGmInCw8K1wNH9yZqcbSQlZ
	GbxPAd+GyIfMBXiO6fyNBFdU1DPGHZgR/1p83HS1ZndC2YNWACqarKcBnRWL+5w1CkNTpBNRxJ2
	meApGTb9JcCFlXve6ztyoAKrkKleZCSOTo9mdwCWv6DLfWpmjsCCrSAzYYa3prxezB8TvZAh6HD
	2ZrxKb9z+QTjG+iKIQk7k0RXLQcIWfSENFQK5KiqVO7yQ5TdvnpFsdj5C90ZvWeaKWgfvxttUW7
	icJwjsxiqhYqn51nkqrTWVGCG6Ud2WHXTtGYFtU2HKPGmWwQQ27ETmtdWZaVgCpGax0NT1Yo8n4
	0cSOZqI1I2EWYNOCeu8eoh
X-Received: by 2002:a05:6000:2dc9:b0:4b7:80c1:11bd with SMTP id ffacd0b85a97d-4e33fdb3f97mr977435f8f.35.1796941478440;
        Thu, 10 Dec 2026 14:24:38 -0800 (PST)
Received: from p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cad9sm1057008f8f.38.2026.12.10.14.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:24:38 -0800 (PST)
Message-ID: <077126ae9bf1e877bd5070ed529b28ec3eb52918.camel@suse.com>
Subject: Re: [PATCH v2 3/4] multipathd: make cli_handlers take a wait_node
From: Martin Wilck <martin.wilck@suse.com>
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, device-mapper
 development <dm-devel@lists.linux.dev>
Date: Thu, 10 Dec 2026 23:24:37 +0100
In-Reply-To: <axshnTQ9JTJDXDia@redhat.com>
References: <20261202045918.224384-1-bmarzins@redhat.com>
	 <20261202045918.224384-4-bmarzins@redhat.com>
	 <179685033925.875024.1764676444962134599.b4-review@b4>
	 <axseXG06XqpcdHVU@redhat.com> <axshnTQ9JTJDXDia@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 17:03 -0500, Benjamin Marzinski wrote:
> On Thu, Dec 10, 2026 at 04:49:17PM -0500, Benjamin Marzinski wrote:
> > On Wed, Dec 09, 2026 at 10:05:39PM +0100, Martin Wilck wrote:
> > > > To enable client handler functions to add clients to wait
> > > > lists, add
> > > > c->wait_node as a cli_handler argument.
> > >=20
> > > wait_for_event() strictly needs to receive a &(struct client-
> > > >wait_node) as
> > > first argument. Is there a reason why we don't use struct client
> > > as an
> > > opaque type in cli_handlers.c, and pass a (struct client *) to
> > > wait_for_event()?
> > > It would be somewhat more type-safe. What you did is also ok and
> > > follows
> > > a common kernel coding idiom, so just an idea.
> >=20
> > But your method makes it easier to set c->error on wakeup, so I
> > think
> > I'll do that.
>=20
> Err, wasn't thinking. it doesn't actually help, We still only have
> the
> wait_node at event completion, so we still have to cast back to the
> client structure there.
>=20
> Personally, I rather not pass opaque pointers around between
> different
> parts of multipathd if there isn't an obvious benefit (for no real
> reason other than personal preference), so I think I keep it as it
> is.

The reason is that, if someone ever passes a (struct wait_node *) to
wait_for_event() which is not embedded in a "struct client", multipathd
will crash or go to Nirwana (and the compiler won't report an error).

Like I said before, it's a common paradigm, and I don't insist.

Martin

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
