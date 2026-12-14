Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237404;
	b=qIY9AmMP08tzUOJvIs/ilorQmILsLRCFDpWpnkPaywMqxvj0oZ5HvMYRkCLlMOFMtIJv
	 JdNIC90DW0rR04bUi0i3IeREbdsBRKCApXj0Re6X8htPRhD5YshJRoE4GGsxkSiDe77cu
	 u6rg1UXHN5rcDDfiV73Cvgiy8DQvCj1mzP2AnbbElpzHSMrprYomA+s1V/f/oBcZJ+EEN
	 brpDxVvNBtK+LECN6DG2NU/m+8y159OnhsrL65utWQd+5CcNRdbf7FYUZG3JbP+b3fz4o
	 uZoEUgd5SeDwxMKeAZBrW7jzjARTKg7yHu3i1vQshfq+PI1/wQZFQTUtzK7+uXE69cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237404;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=S9obririBTKfaMugJb6WAD7mikctjOYE0bMvWUwBL2M=;
	b=E7sjPKfL/t8xpPi+dLmDVqXzRqA+/bM9N9ZC5QkDbKekmk0U0lPg2UJ5rJBn6iBIBY43
	 p43KVnsfW+CpdlZYXS4Ifm7OjMh7ljnSmCEn+JnlBvQMPwrW9kdyXUtsa4Xz1RVlBP0Tu
	 C7r7C5JdL3OOizzcKmAmQcEt+/osR+c4XzbTnkOhMsULUT7dlxyj/TJFg7rViYXawr20B
	 WtJuHWjbIaRjpsUpUxF0kchDOKtlTy+CMNmZS81sTV8gq7cQsEHI+2xEDeZKxlq3tAKs+
	 5IRO1ETHAdbTN8ylIrlnDHVBklXXxrvDSOScN0LriURrTW+BnwNcne87jr51PTJ924w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZIvwki9I;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZIvwki9I;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27DC606A31D
	for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 08:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZIvwki9I;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZIvwki9I
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 3EFDE1FF92;
	Mon, 14 Dec 2026 08:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797237402; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S9obririBTKfaMugJb6WAD7mikctjOYE0bMvWUwBL2M=;
	b=ZIvwki9IoiuXD185Tjl7yj3cpf1avnWZpOvF20tF4oLAZotqJYj0z3FHviZHj37NSvfDUT
	hwh+B+hFBWs4QwKkkOV5CvfNHdM/RlT9DVIPJXA7DDJUM3MMC0kg6HhIuvkcfI1fsjHyAz
	9UAzeBw6FpUm5lQie6Vc1hzHbpqIVVQ=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=ZIvwki9I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797237402; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S9obririBTKfaMugJb6WAD7mikctjOYE0bMvWUwBL2M=;
	b=ZIvwki9IoiuXD185Tjl7yj3cpf1avnWZpOvF20tF4oLAZotqJYj0z3FHviZHj37NSvfDUT
	hwh+B+hFBWs4QwKkkOV5CvfNHdM/RlT9DVIPJXA7DDJUM3MMC0kg6HhIuvkcfI1fsjHyAz
	9UAzeBw6FpUm5lQie6Vc1hzHbpqIVVQ=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 04DB01344F;
	Mon, 14 Dec 2026 08:36:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 1JdMM5mqH2thJgAAD6G6ig
	(envelope-from <mwilck@suse.com>); Mon, 14 Dec 2026 08:36:41 +0000
Message-ID: <a1602601c0f0865bad45f8f57f8ad7b8968ba508.camel@suse.com>
Subject: Re: [PATCH v4 2/5] libmultipath: unmangle WWIDs if necessary
From: Martin Wilck <mwilck@suse.com>
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, 
	dm-devel@lists.linux.dev
Date: Mon, 14 Dec 2026 09:36:41 +0100
In-Reply-To: <axzKpJ7TYZRtb0Mq@redhat.com>
References: <20261210225456.142668-1-mwilck@suse.com>
	 <20261210225456.142668-3-mwilck@suse.com> <axyV8L5B16hypPFP@redhat.com>
	 <axzKpJ7TYZRtb0Mq@redhat.com>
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
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.com:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 3EFDE1FF92
X-Spam-Flag: NO

On Fri, 2026-12-11 at 23:16 -0500, Benjamin Marzinski wrote:
>=20
> I'm a little fuzzy on how we can have an invalid character. Wouldn't
> these be mangled before they got to us. In your earlier version, our
> whitelist was more restrictive that scsi_id's, so this could happen.
> But
> can it now?

It depends on the tool that is used in udev rules to print the WWID
string. It could still be the "old" sg_inq, or anything else that we
support. My intention was to keep compatibility with the old version.

The examples in patch 4/5 illustrate how these situations can come to
pass.

Martin

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
