Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637541;
	b=mrSHExM0Y4YmTr5jAjOYAKcki49sOa7FxGzPyy1SsFRuJB3gJwq5aGMvPDHxvwFluoEv
	 NOpXaC+FKO12WSyVmtyJv0+YXttYj/k7JyF1AfIF5F+0G2xkN20NLUS0yPsvNVePjeo0O
	 jSBfrPgOeZzRGWddRuC2YkACEJCrg6Y4ZG0XI64gbMaB/tChCotDlpa19mMYprietBVCl
	 V/iL8krNUoev404o/adqqt68/yEuJo9AWdg/mk9BZBRcgHrjqlvDnsM5XScBqnMYEDLw4
	 BqDHlUVfwEwPERIZiIAbQkMszUajwqcFuXYosFqGcpzrqgD+0lIuXciivAVNUAelzSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637541;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=h1NBTo0ObBmVUMxH3DmNwkN3UQNQtt+11KIYf/rsW8c=;
	b=IaPFjapopZLHypoBQXqpEk2bODqQU39PGzAqf4BMI+WV85xjmJQAC2Bwk7dNqV79WyYA
	 OEgojnymTrRRGDCRkROcnhuencHaGqf+5B/ONgi4afuvV7wk/13VI+49OyaSAmGEx6k7w
	 oSKFW1Qaj0eN5q4kI9FN2Rr9aZto75HZImtHUbWhF/uBcazBEzZ7YwNrHYlITUAr/1HFC
	 98Txq42O+b5Wg2vFnX+Lfxkzu/E2EW4FqY4ZhajIOrUHSwn1AxYbSi5yzc8xuQCEsSPXs
	 merr8pHaghjct5pA4DVr0/skaSyAqpU8M7gGSYpUgiGHbeFNLBX/iIynOR105TXtgig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="Sa1yP/6v";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="Sa1yP/6v";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C900E606A32E
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 23:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C900E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Sa1yP/6v;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Sa1yP/6v
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8037821C57;
	Fri, 18 Dec 2026 23:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797637496; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=h1NBTo0ObBmVUMxH3DmNwkN3UQNQtt+11KIYf/rsW8c=;
	b=Sa1yP/6vx4XnfxqTjbhdDu7qtbBWEtOkWgZb2rIV4wPm+Vg07cMyMDdhGGnuo2L3xqXhA8
	BOVBfTsLdcS2vBElbF9z+yX6jopz3JRnZ9teH4aOrKOdxTC0dpPM3on3CydS9rIjj08boq
	7odBM6aM3cI7rxTb4Y6pQmRbWDBz9lI=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b="Sa1yP/6v"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797637496; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=h1NBTo0ObBmVUMxH3DmNwkN3UQNQtt+11KIYf/rsW8c=;
	b=Sa1yP/6vx4XnfxqTjbhdDu7qtbBWEtOkWgZb2rIV4wPm+Vg07cMyMDdhGGnuo2L3xqXhA8
	BOVBfTsLdcS2vBElbF9z+yX6jopz3JRnZ9teH4aOrKOdxTC0dpPM3on3CydS9rIjj08boq
	7odBM6aM3cI7rxTb4Y6pQmRbWDBz9lI=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 974041348F;
	Fri, 18 Dec 2026 23:44:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id gh5SIHfFJWudCwAAD6G6ig
	(envelope-from <mwilck@suse.com>); Fri, 18 Dec 2026 23:44:55 +0000
Message-ID: <7fc31814f320b3046efdc8468312217ac3f8a6d1.camel@suse.com>
Subject: Re: [PATCH v3 1/3] multipathd: add a flushing reload command
From: Martin Wilck <mwilck@suse.com>
To: Ganesh Andhale <gandhale@redhat.com>, christophe.varoqui@opensvc.com
Cc: dm-devel@lists.linux.dev, bmarzins@redhat.com
Date: Sat, 19 Dec 2026 00:44:55 +0100
In-Reply-To: <20261216123437.19289-2-gandhale@redhat.com>
References: <20261216123437.19289-1-gandhale@redhat.com>
	 <20261216123437.19289-2-gandhale@redhat.com>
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
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.com:dkim];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 8037821C57
X-Spam-Flag: NO

On Wed, 2026-12-16 at 18:04 +0530, Ganesh Andhale wrote:
> Multipath maps keep their existing queue limits on a noflush reload,
> even if a user changes a queue limit on an underlying path device.
> A resize uses a flushing reload, but there is no command to request
> one when the map size stays the same. Users must remove and recreate
> the map to pick up the new limits in that case.
>=20
> Add "reload map <map> flushio" to let users refresh queue limits on
> an existing map. Reuse the flushing reload path used by resize and
> preserve the behavior of plain reload. Document the risk of failing
> queued I/O and add a CLI parser test.
>=20
> Signed-off-by: Ganesh Andhale <gandhale@redhat.com>

You have ignored all remarks I made about your v2 1/1 from Dec 15th.

Martin

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
